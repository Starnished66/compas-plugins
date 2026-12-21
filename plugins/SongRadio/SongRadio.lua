-- Song Radio: from Now Playing, keeps the current song playing and fills Up
-- Next with songs from the card that fit it, topping up as it plays.
-- Offline: library tags and the plugin's own co-listening log only.
plugin.define({ id = "compas.song_radio", name = "Song Radio", version = "1.0.0", api_min = 20 })
math.randomseed(os.time())

-- Players with queue_add keep the playing song and append to Up Next. Older
-- ones can only replace the queue, so the song restarts and is put back where
-- it was, and the list is refilled when its last song plays.
local HAS_QUEUE_ADD = plugin.has_capability("playback.queue_add")
local STAY_ON_SCREEN = plugin.has_capability("playback.stay_on_screen")

local C = {
    BATCH = 20,
    BATCH_REPLACE = 40,     -- without queue_add the whole queue is replaced, so go bigger
    MIN_RESUME = 2,         -- seconds; shorter positions are not restored
    END_TICK = 1,
    SHARE_SAME = 0.3,
    SHARE_RELATED = 0.4,
    ALBUM_CAP = 2,
    REFILL_AT = 5,          -- top up when this many session songs or fewer remain
    QUEUED_KEEP = 300,
    RELATED_ARTISTS = 4,
    PAGE = 15,              -- songs per artist query
    SAMPLE_PAGE = 20,       -- rows per random library sample
    SAMPLE_PAGES = 6,       -- samples per batch, at most
    GENRE_LOOKUPS = 15,     -- get_track_metadata calls per batch (players without genre rows)
    GENRE_KEEP = 100,       -- genre matches kept between batches
    NEAR_END = 10,          -- seconds; with less left, the seed is not restarted
    SEEK_END_GAP = 5,       -- seconds; never seek closer than this to the end
    MAX_ARTISTS = 400,
    MAX_NEIGHBOURS = 20,
    MAX_NAME = 80,
    SITTING_GAP = 1800,
    SITTING_MAX = 20,
    SKIP_WINDOW = 30,
    SKIP_MIN_LENGTH = 60,
    SKIP_BLOCK = 2,
    MAX_SKIPS = 300,
    SAVE_EVERY = 60,
}

--------------------------------------------------------------------------------
-- Translations
--------------------------------------------------------------------------------
local T = {
    de = { ["Song radio"] = "Song-Radio", ["Song radio on"] = "Song-Radio an",
        ["Play a song from your library first"] = "Zuerst einen Titel aus der Bibliothek abspielen",
        ["Could not start song radio"] = "Song-Radio konnte nicht gestartet werden" },
    es = { ["Song radio"] = "Radio de canción", ["Song radio on"] = "Radio de canción On",
        ["Play a song from your library first"] = "Reproduce primero una canción de tu biblioteca",
        ["Could not start song radio"] = "No se pudo iniciar la radio de canción" },
    fi = { ["Song radio"] = "Kappaleradio", ["Song radio on"] = "Kappaleradio päällä",
        ["Play a song from your library first"] = "Soita ensin kappale kirjastosta",
        ["Could not start song radio"] = "Kappaleradion käynnistys epäonnistui" },
    fr = { ["Song radio"] = "Radio du titre", ["Song radio on"] = "Radio du titre activée",
        ["Play a song from your library first"] = "Lancez d'abord un titre de la bibliothèque",
        ["Could not start song radio"] = "Impossible de lancer la radio du titre" },
    it = { ["Song radio"] = "Radio del brano", ["Song radio on"] = "Radio del brano attiva",
        ["Play a song from your library first"] = "Riproduci prima un brano della libreria",
        ["Could not start song radio"] = "Impossibile avviare la radio del brano" },
    ja = { ["Song radio"] = "ソングラジオ", ["Song radio on"] = "ソングラジオをオンにしました",
        ["Play a song from your library first"] = "先にライブラリの曲を再生してください",
        ["Could not start song radio"] = "ソングラジオを開始できません" },
    ko = { ["Song radio"] = "곡 라디오", ["Song radio on"] = "곡 라디오 켜짐",
        ["Play a song from your library first"] = "먼저 라이브러리의 곡을 재생하세요",
        ["Could not start song radio"] = "곡 라디오를 시작할 수 없습니다" },
    nl = { ["Song radio"] = "Nummerradio", ["Song radio on"] = "Nummerradio aan",
        ["Play a song from your library first"] = "Speel eerst een nummer uit je bibliotheek af",
        ["Could not start song radio"] = "Nummerradio kon niet starten" },
    pt = { ["Song radio"] = "Rádio da música", ["Song radio on"] = "Rádio da música ativada",
        ["Play a song from your library first"] = "Reproduza primeiro uma música da biblioteca",
        ["Could not start song radio"] = "Não foi possível iniciar a rádio da música" },
    ru = { ["Song radio"] = "Радио песни", ["Song radio on"] = "Радио песни включено",
        ["Play a song from your library first"] = "Сначала включите песню из библиотеки",
        ["Could not start song radio"] = "Не удалось запустить радио песни" },
    uk = { ["Song radio"] = "Радіо пісні", ["Song radio on"] = "Радіо пісні увімкнено",
        ["Play a song from your library first"] = "Спершу увімкніть пісню з бібліотеки",
        ["Could not start song radio"] = "Не вдалося запустити радіо пісні" },
    vi = { ["Song radio"] = "Radio bài hát", ["Song radio on"] = "Đã bật radio bài hát",
        ["Play a song from your library first"] = "Hãy phát một bài hát trong thư viện trước",
        ["Could not start song radio"] = "Không thể bật radio bài hát" },
    zh_CN = { ["Song radio"] = "歌曲电台", ["Song radio on"] = "歌曲电台已开启",
        ["Play a song from your library first"] = "请先播放资料库中的歌曲",
        ["Could not start song radio"] = "无法开启歌曲电台" },
}

local function tr(s) return plugin.tr(s, T) end

--------------------------------------------------------------------------------
-- Helpers
--------------------------------------------------------------------------------
local function valid_text(s)
    if type(s) ~= "string" then return false end
    return not utf8 or utf8.len(s) ~= nil
end

-- Case-folded key with no control characters; nil for empty or unusable names.
local function fold(name)
    if not valid_text(name) then return nil end
    local k = name:gsub("[%c]", " "):match("^%s*(.-)%s*$"):lower()
    if k == "" or #k > C.MAX_NAME then return nil end
    return k
end

local function shuffle(t)
    for i = #t, 2, -1 do
        local j = math.random(i)
        t[i], t[j] = t[j], t[i]
    end
    return t
end

local function first_genre(g)
    if type(g) ~= "string" then return nil end
    return fold(g:match("^[^;/]*"))
end

--------------------------------------------------------------------------------
-- Co-listening log
--------------------------------------------------------------------------------
local artists = {}       -- key -> { name, t, nc, n = { key -> count } }
local artist_count = 0
local sitting, sitting_time = {}, 0
local skips, skip_order = {}, {}
local prev_play          -- { path, start, length } of the previous local track
local dirty, last_save = false, 0

local function load_log()
    local raw = plugin.storage.get("log")
    local data = raw and plugin.json_decode(raw)
    if type(data) == "table" and data.v == 2 and type(data.a) == "table" then
        local keys, parsed = {}, {}
        for i, line in ipairs(data.a) do
            if type(line) == "string" and artist_count < C.MAX_ARTISTS then
                local f = {}
                for part in (line .. "\t"):gmatch("([^\t]*)\t") do f[#f + 1] = part end
                local key = fold(f[1])
                if key and not artists[key] then
                    artists[key] = { name = f[1], t = tonumber(f[2]) or 0, nc = 0, n = {} }
                    artist_count = artist_count + 1
                    keys[i], parsed[i] = key, f
                end
            end
        end
        for i, f in pairs(parsed) do
            local a = artists[keys[i]]
            for j = 3, #f do
                local idx, c = f[j]:match("^(%d+):(%d+)$")
                local nk = idx and keys[tonumber(idx)]
                if nk and nk ~= keys[i] and a.nc < C.MAX_NEIGHBOURS then
                    a.n[nk] = tonumber(c)
                    a.nc = a.nc + 1
                end
            end
        end
    end
    raw = plugin.storage.get("skips")
    data = raw and plugin.json_decode(raw)
    if type(data) == "table" then
        for _, line in ipairs(data) do
            local c, path = tostring(line):match("^(%d+)\t(.+)$")
            if c and not skips[path] and #skip_order < C.MAX_SKIPS then
                skips[path] = tonumber(c)
                skip_order[#skip_order + 1] = path
            end
        end
    end
end

local function save_log()
    -- Neighbours are stored as positions in this same array, not repeated names.
    local order, index = {}, {}
    for k in pairs(artists) do order[#order + 1] = k; index[k] = #order end
    local lines = {}
    for i, k in ipairs(order) do
        local a = artists[k]
        local f = { (a.name:gsub("%c", " ")), tostring(a.t) }
        for nk, c in pairs(a.n) do
            if index[nk] then f[#f + 1] = index[nk] .. ":" .. c end
        end
        lines[i] = table.concat(f, "\t")
    end
    local sk = {}
    for _, path in ipairs(skip_order) do sk[#sk + 1] = skips[path] .. "\t" .. path end
    local a_json = plugin.json_encode({ v = 2, a = lines })
    local s_json = plugin.json_encode(sk)
    local log_ok = a_json and plugin.storage.set("log", a_json)
    local skips_ok = s_json and plugin.storage.set("skips", s_json)
    if log_ok and skips_ok then dirty = false end
    last_save = os.time()
end

local function maybe_save(now)
    if dirty and now - last_save >= C.SAVE_EVERY then save_log() end
end

local function evict_oldest_artist()
    local oldest, oldest_t
    for k, a in pairs(artists) do
        if not oldest_t or a.t < oldest_t then oldest, oldest_t = k, a.t end
    end
    if oldest then
        artists[oldest] = nil
        artist_count = artist_count - 1
    end
end

local function bump(from, to)
    local a = artists[from]
    if not a or not artists[to] then return end
    if not a.n[to] then
        a.nc = a.nc + 1
        a.n[to] = 0
    end
    a.n[to] = a.n[to] + 1
    if a.nc > C.MAX_NEIGHBOURS then
        local weakest, weakest_c
        for k, c in pairs(a.n) do
            if k ~= to and (not weakest_c or c < weakest_c) then weakest, weakest_c = k, c end
        end
        if weakest then a.n[weakest] = nil; a.nc = a.nc - 1 end
    end
end

local function record_artist(name, now)
    local key = fold(name)
    if not key then return end
    local a = artists[key]
    if not a then
        if artist_count >= C.MAX_ARTISTS then evict_oldest_artist() end
        a = { name = name, t = now, nc = 0, n = {} }
        artists[key] = a
        artist_count = artist_count + 1
    else
        a.name, a.t = name, now
    end
    if now - sitting_time > C.SITTING_GAP then sitting = {} end
    for i = #sitting, 1, -1 do
        local k = sitting[i]
        if k == key then
            table.remove(sitting, i)
        else
            bump(key, k)
            bump(k, key)
        end
    end
    sitting[#sitting + 1] = key
    while #sitting > C.SITTING_MAX do table.remove(sitting, 1) end
    sitting_time = now
    dirty = true
end

local function add_skip(path)
    if not skips[path] then
        skip_order[#skip_order + 1] = path
        skips[path] = 0
        while #skip_order > C.MAX_SKIPS do
            skips[table.remove(skip_order, 1)] = nil
        end
    end
    skips[path] = skips[path] + 1
    dirty = true
end

local function log_play(path, length, primary_artist, now)
    if prev_play and prev_play.path ~= path and now - prev_play.start < C.SKIP_WINDOW
        and prev_play.length > C.SKIP_MIN_LENGTH then
        add_skip(prev_play.path)
    end
    prev_play = { path = path, start = now, length = tonumber(length) or 0 }
    if primary_artist and primary_artist ~= "" then record_artist(primary_artist, now) end
    maybe_save(now)
end

--------------------------------------------------------------------------------
-- Radio session
--------------------------------------------------------------------------------
local session   -- { seed, key, names, genre, list, set, last_key, gpool, pending, fl }
local end_timer    -- interval handle while a session without queue_add runs
local defer_timer  -- one-shot handle: a refill waiting until track_started has returned

local function stop_end_timer()
    if end_timer then plugin.clear_interval(end_timer); end_timer = nil end
end

local function stop_timers()
    stop_end_timer()
    if defer_timer then plugin.clear_interval(defer_timer); defer_timer = nil end
end

local function end_session()
    stop_timers()
    session = nil
end

local function batch_size() return HAS_QUEUE_ADD and C.BATCH or C.BATCH_REPLACE end

local function song_key(s) return fold(s.artist or "") or "" end

local function album_key(s)
    local al = fold(s.album or "")
    if not al then return nil end
    return al .. "\0" .. (fold(s.album_artist or "") or "")
end

-- Keys are worked out once, when a song enters a pool.
local function prep(s)
    if not s.sk then s.sk, s.ak = song_key(s), album_key(s) end
    return s
end

local function eligible(s)
    local p = s.path
    return type(p) == "string" and p ~= "" and p ~= session.seed and not session.set[p]
        and (skips[p] or 0) < C.SKIP_BLOCK
end

-- Songs matching an exact filter, from a random window when there are more
-- than one page.
local function songs_for(filter)
    -- Each query costs about the same whatever its size, so the total is
    -- learned once per session and later batches read one random window.
    local key = (filter.artist and "a\0" .. filter.artist) or ("aa\0" .. (filter.album_artist or ""))
    local total = session.totals[key]
    if not total then
        local probe, n = plugin.library_get_songs(0, 1, filter)
        total = type(probe) == "table" and (n or 0) or 0
        session.totals[key] = total
        if total <= 1 then return type(probe) == "table" and probe or {} end
    end
    if total == 0 then return {} end
    local start = total > C.PAGE and math.random(0, total - C.PAGE) or 0
    local songs = plugin.library_get_songs(start, C.PAGE, filter)
    return type(songs) == "table" and songs or {}
end

local function add_songs(pool, seen, songs)
    for _, s in ipairs(songs) do
        if eligible(s) and not seen[s.path] then
            seen[s.path] = true
            pool[#pool + 1] = prep(s)
        end
    end
end

local function same_artist_pool(seen)
    local pool = {}
    for _, name in ipairs(session.names) do
        add_songs(pool, seen, songs_for({ artist = name }))
        add_songs(pool, seen, songs_for({ album_artist = name }))
    end
    return shuffle(pool)
end

local function related_pool(seen)
    local pool = {}
    local me = artists[session.key]
    if not me then return pool end
    local ranked = {}
    for k, c in pairs(me.n) do
        if k ~= session.key and artists[k] then ranked[#ranked + 1] = { k, c } end
    end
    table.sort(ranked, function(x, y) return x[2] > y[2] end)
    for i = 1, math.min(C.RELATED_ARTISTS, #ranked) do
        add_songs(pool, seen, songs_for({ artist = artists[ranked[i][1]].name }))
    end
    return shuffle(pool)
end

-- Does this sampled row match the seed's genre? Rows carry `genre` on newer
-- players; otherwise ask for the tags, a few times per batch.
local function genre_match(s, budget)
    if not session.genre then return false end
    if type(s.genre) == "string" then return first_genre(s.genre) == session.genre end
    if budget.left <= 0 then return false end
    budget.left = budget.left - 1
    local md = plugin.get_track_metadata(s.path)
    return md and first_genre(md.genre) == session.genre
end

-- Random library sample: songs whose genre matches the seed's go to the genre
-- pool, the rest to the fill pool. Genre matches left over from earlier
-- batches come first. Stops once the batch has enough to draw from.
local function sample_pools(seen, size, want_genre)
    local genre_pool, fill_pool = {}, {}
    add_songs(genre_pool, seen, session.gpool)
    session.gpool = {}
    local total = plugin.library_song_count() or 0
    local budget = { left = C.GENRE_LOOKUPS }
    for _ = 1, C.SAMPLE_PAGES do
        if total <= 0 or (#genre_pool >= want_genre and #genre_pool + #fill_pool >= size) then break end
        local songs = plugin.library_get_songs(math.random(0, math.max(0, total - C.SAMPLE_PAGE)), C.SAMPLE_PAGE)
        for _, s in ipairs(type(songs) == "table" and songs or {}) do
            if eligible(s) and not seen[s.path] then
                seen[s.path] = true
                if genre_match(s, budget) then
                    genre_pool[#genre_pool + 1] = prep(s)
                elseif #fill_pool < size then
                    fill_pool[#fill_pool + 1] = prep(s)
                end
            end
        end
    end
    return shuffle(genre_pool), shuffle(fill_pool)
end

local function build_batch()
    local size = batch_size()
    local n_same = math.floor(size * C.SHARE_SAME + 0.5)
    local n_related = math.floor(size * C.SHARE_RELATED + 0.5)
    local n_genre = size - n_same - n_related

    local seen = {}
    local pools = { same = { list = same_artist_pool(seen), cur = 1 },
                    related = { list = related_pool(seen), cur = 1 } }
    local genre_pool, fill_pool = sample_pools(seen, size, session.genre and n_genre or 0)
    pools.genre = { list = genre_pool, cur = 1 }
    pools.fill = { list = fill_pool, cur = 1 }

    local slots = {}
    for i = 1, size do
        slots[i] = i <= n_same and "same" or (i <= n_same + n_related and "related" or "genre")
    end
    shuffle(slots)

    local used, albums, batch = {}, {}, {}
    local prev_key = session.last_key
    -- First unused song of the pool that fits; used ones are skipped by a
    -- cursor, never removed from the middle.
    local function pull(name, strict)
        local pool = pools[name]
        local list = pool.list
        while list[pool.cur] and used[list[pool.cur]] do pool.cur = pool.cur + 1 end
        for i = pool.cur, #list do
            local s = list[i]
            if not used[s] and (not s.ak or (albums[s.ak] or 0) < C.ALBUM_CAP)
                and not (strict and s.sk == prev_key) then
                used[s] = true
                if s.ak then albums[s.ak] = (albums[s.ak] or 0) + 1 end
                return s
            end
        end
    end
    local order = { "same", "related", "genre", "fill" }
    for _, slot in ipairs(slots) do
        local s = pull(slot, true)
        for _, name in ipairs(order) do
            if s then break end
            s = pull(name, true)
        end
        for _, name in ipairs(order) do
            if s then break end
            s = pull(name, false)
        end
        if s then
            batch[#batch + 1] = s
            prev_key = s.sk
        end
    end
    -- Genre matches not used now wait for the next batch.
    for i = 1, #genre_pool do
        local s = genre_pool[i]
        if not used[s] and #session.gpool < C.GENRE_KEEP then session.gpool[#session.gpool + 1] = s end
    end
    return batch
end

local function remember_batch(batch)
    for i, s in ipairs(batch) do
        session.list[#session.list + 1] = s.path
        session.set[s.path] = true
        if i == #batch then session.last_key = s.sk end
    end
    while #session.list > C.QUEUED_KEEP do
        session.set[table.remove(session.list, 1)] = nil
    end
end

-- Without queue_add: which songs of the list given to play_list have started.
local function new_play_state(paths)
    local fl = { set = {}, played = {}, left = 0 }
    for _, p in ipairs(paths) do
        if not fl.set[p] then
            fl.set[p] = true
            fl.left = fl.left + 1
        end
    end
    return fl
end

-- `upcoming`: with queue_add, the session songs still to play; the queue is
-- then replaced by them plus the batch, which drops the songs already played.
-- Without queue_add: a song of the session that stopped by itself (not paused)
-- means the list ran out, whatever the play order was.
local refill_replace

local function end_tick()
    local sess = session
    if not sess then stop_end_timer(); return end
    local path = plugin.get_current_track_path()
    local stopped = (path == sess.seed or sess.set[path]) and not plugin.is_playing() and not plugin.is_paused()
    -- Two stopped ticks in a row, so the instant between two songs is not taken for the end.
    if stopped and sess.stopped then
        sess.stopped = false
        refill_replace()
    else
        sess.stopped = stopped
    end
end

local function arm_end_timer()
    end_timer = end_timer or plugin.set_interval(C.END_TICK, end_tick)
end

local function queue_batch(batch, replace, upcoming)
    local paths = {}
    for i, s in ipairs(batch) do paths[i] = s.path end
    if HAS_QUEUE_ADD then
        for i, p in ipairs(upcoming or {}) do table.insert(paths, i, p) end
        local ok, why = plugin.queue_add(paths, replace and { replace = true } or nil)
        if not ok then return false, why end
        session.queued = (replace and 0 or session.queued) + #paths
        remember_batch(batch)
    else
        -- play_list starts a song at once, so the session must know the batch
        -- before track_started arrives. A pending seed restart leads the list.
        remember_batch(batch)
        if session.pending then table.insert(paths, 1, session.seed) end
        session.fl = new_play_state(paths)
        plugin.play_list(paths, 1, STAY_ON_SCREEN and { open_player = false } or nil)
        arm_end_timer()
    end
    return true
end

local function start()
    local path = plugin.get_current_track_path()
    local md = path and plugin.get_track_metadata(path)
    if not md then
        plugin.show_toast(tr("Play a song from your library first"))
        return
    end
    local _, np_artist, _, _, primary = plugin.get_now_playing()
    local artist = (primary and primary ~= "") and primary or md.artist or np_artist or ""
    local names = {}
    if artist ~= "" then names[1] = artist end
    local aa = md.album_artist
    if aa and aa ~= "" and aa ~= artist then names[#names + 1] = aa end
    session = {
        seed = path, key = fold(artist) or "", names = names, genre = first_genre(md.genre),
        list = {}, set = {}, last_key = fold(artist) or "", gpool = {}, totals = {},
    }
    stop_timers()
    local batch = build_batch()
    if not HAS_QUEUE_ADD then
        -- The seed restarts with the new list; with almost nothing left of it,
        -- the batch plays alone instead.
        local pos = tonumber(plugin.get_position()) or 0
        local dur = tonumber(plugin.get_duration()) or 0
        if dur <= 0 or dur - pos >= C.NEAR_END then session.pending = { path = path, pos = pos } end
    end
    if #batch == 0 or not queue_batch(batch, true) then
        end_session()
        plugin.show_toast(tr("Could not start song radio"))
        return
    end
    plugin.show_toast(tr("Song radio on"))
end

-- Without queue_add: put the seed back where it was after the restart, unless
-- that is within a few seconds of its end.
local function resume_seed(path)
    local pending = session.pending
    if not pending then return end
    session.pending = nil
    if path ~= pending.path or pending.pos < C.MIN_RESUME then return end
    local dur = tonumber(plugin.get_duration()) or 0
    if dur > 0 and dur - pending.pos < C.SEEK_END_GAP then return end
    plugin.seek(pending.pos)
end

-- Without queue_add: replace the finished list with a fresh batch.
function refill_replace()
    stop_timers()
    local batch = build_batch()
    if #batch == 0 or not queue_batch(batch, false) then end_session() end
end

-- Without queue_add: a song starting after all have played (the list wrapped,
-- as with Repeat all) refills the list. The same song restarting (Repeat one)
-- does not. The end of the list is caught by end_tick.
local function top_up_replace(path)
    if path ~= session.seed and not session.set[path] then end_session(); return end
    resume_seed(path)
    local fl = session.fl
    if not fl.set[path] or path == fl.last then return end
    fl.last = path
    if fl.left == 0 then
        -- A song started inside track_started must not be replaced there.
        if not defer_timer then
            local sess = session
            defer_timer = plugin.set_interval(1, function()
                plugin.clear_interval(defer_timer)
                defer_timer = nil
                if session == sess then refill_replace() end
            end)
        end
        return
    end
    if not fl.played[path] then
        fl.played[path] = true
        fl.left = fl.left - 1
    end
end

local function top_up(path)
    if not session then return end
    if not HAS_QUEUE_ADD then top_up_replace(path); return end
    local remaining
    if path == session.seed then
        remaining = #session.list
    elseif session.set[path] then
        for i = #session.list, 1, -1 do
            if session.list[i] == path then remaining = #session.list - i; break end
        end
    end
    if not remaining then end_session(); return end
    if remaining > C.REFILL_AT then return end
    local batch = build_batch()
    if #batch == 0 then return end
    local upcoming
    if session.queued - remaining >= C.QUEUED_KEEP then
        upcoming = {}
        for i = #session.list - remaining + 1, #session.list do upcoming[#upcoming + 1] = session.list[i] end
    end
    local ok, why = queue_batch(batch, upcoming ~= nil, upcoming)
    if not ok and (why == "not_playing" or why == "not_allowed") then end_session() end
end

--------------------------------------------------------------------------------
-- Events and entry point
--------------------------------------------------------------------------------
plugin.on("track_started", function(_title, _artist, _album, length, provider, _track_id, primary_artist)
    local now = os.time()
    local path = plugin.get_current_track_path()
    if provider == nil or provider == "" then
        if path and path ~= "" then log_play(path, length, primary_artist, now) end
    else
        prev_play = nil
    end
    if session and path and path ~= "" then top_up(path) end
end)

plugin.on("queue_exhausted", function(direction)
    if session and not HAS_QUEUE_ADD and direction == 1 then refill_replace() end
end)

plugin.on("suspending", function()
    if dirty then save_log() end
end)

load_log()

if plugin.has_capability("ui.player_menu") then
    plugin.register_list_item("player", tr("Song radio"), start)
end
