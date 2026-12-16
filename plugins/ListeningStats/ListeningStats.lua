-- Listening Stats plugin for Compás
-- Tracks listening time and play counts with pure Lua and plugin.storage.

plugin.define({
    id = "org.compasmusic.listening_stats",
    name = "Listening Stats",
    version = "1.0.0",
    api_min = 21,
})

local C = {
    ICON_MENU = "ListeningStats/icon.png",
    ICON_GAUGE_SONGS = "ListeningStats/images/songs.png",
    ICON_GAUGE_ALBUMS = "ListeningStats/images/albums.png",
    ICON_GAUGE_ARTISTS = "ListeningStats/images/artists.png",
    ICON_FALLBACK_ARTIST = "ListeningStats/images/artist.png",
    ICON_FALLBACK_ALBUM = "ListeningStats/images/album.png",
    TRACK_SHARDS = 16,
    ALL_SHARDS = 4,
    SAMPLE_INTERVAL = 5,
    SAMPLE_CAP = 6,
    MIN_TRACK_CATALOG_SEC = 10,
    FLUSH_INTERVAL = 60,
    CAPTION_REFRESH_INTERVAL = 60,
    MAX_LIST_ROWS = 100,
    MAX_COVER_IN_FLIGHT = 16,
    ICON_BATCH_SIZE = 4,
    OPEN_LOAD_BUDGET_SEC = 0.004,
    SWITCH_LOAD_BUDGET_SEC = 0.006,
    MAX_PACKED_LIB_ID = 0x3FFFFE, -- 4,194,302 (lib_id + 1 fits in 22 bits)
    MAX_TRACK_ID = 0x1FFFFF,      -- 2,097,151 (fits in 21 bits for tid << 43)
}

--------------------------------------------------------------------------------
-- Translations (all 13 firmware languages; aligned with compas-firmware .po)
--------------------------------------------------------------------------------
local T = {
    de = {
        ["Listening stats"] = "Hörstatistik", ["Period"] = "Zeitraum",
        ["Week"] = "Woche", ["Month"] = "Monat", ["Year"] = "Jahr", ["All time"] = "Gesamt",
        ["All artists"] = "Alle Interpreten", ["Top albums"] = "Top-Alben",
        ["Top songs"] = "Top-Titel", ["Reset statistics"] = "Statistik zurücksetzen",
        ["No plays in this period yet."] = "Noch keine Wiedergaben in diesem Zeitraum.",
        ["Reset listening statistics?"] = "Hörstatistik zurücksetzen?", ["Reset"] = "Zurücksetzen",
        ["Statistics cleared"] = "Statistik zurückgesetzt", ["Track not available"] = "Titel nicht verfügbar",
        ["Unknown artist"] = "Unbekannter Interpret", ["Unknown album"] = "Unbekanntes Album",
        ["%s listened · %s"] = "%s · %s", ["%d min"] = "%d min", ["%d h"] = "%d h",
        ["%d h %d min"] = "%d h %d min", ["%d d"] = "%d d", ["%d d %d h"] = "%d d %d h",
        ["%d song"] = "%d Titel", ["%d songs"] = "%d Titel",
        ["%d album"] = "%d Album", ["%d albums"] = "%d Alben",
        ["%d artist"] = "%d Interpret", ["%d artists"] = "%d Interpreten",
        ["%d play"] = "%d Wiedergabe", ["%d plays"] = "%d Wiedergaben",
    },
    es = {
        ["Listening stats"] = "Estadísticas", ["Period"] = "Período",
        ["Week"] = "Semana", ["Month"] = "Mes", ["Year"] = "Año", ["All time"] = "Todo",
        ["All artists"] = "Todos los artistas", ["Top albums"] = "Álbumes más reproducidos",
        ["Top songs"] = "Canciones más reproducidas", ["Reset statistics"] = "Restablecer estadísticas",
        ["No plays in this period yet."] = "Aún no hay reproducciones en este período.",
        ["Reset listening statistics?"] = "¿Restablecer las estadísticas?", ["Reset"] = "Restablecer",
        ["Statistics cleared"] = "Estadísticas restablecidas", ["Track not available"] = "Pista no disponible",
        ["Unknown artist"] = "Artista desconocido", ["Unknown album"] = "Álbum desconocido",
        ["%s listened · %s"] = "%s escuchados · %s", ["%d min"] = "%d min", ["%d h"] = "%d h",
        ["%d h %d min"] = "%d h %d min", ["%d d"] = "%d d", ["%d d %d h"] = "%d d %d h",
        ["%d song"] = "%d canción", ["%d songs"] = "%d canciones",
        ["%d album"] = "%d álbum", ["%d albums"] = "%d álbumes",
        ["%d artist"] = "%d artista", ["%d artists"] = "%d artistas",
        ["%d play"] = "%d reprod.", ["%d plays"] = "%d reprod.",
    },
    fi = {
        ["Listening stats"] = "Kuuntelutilastot", ["Period"] = "Aikaväli",
        ["Week"] = "Viikko", ["Month"] = "Kuukausi", ["Year"] = "Vuosi", ["All time"] = "Kaikki",
        ["All artists"] = "Kaikki esittäjät", ["Top albums"] = "Suosituimmat albumit",
        ["Top songs"] = "Suosituimmat kappaleet", ["Reset statistics"] = "Palauta tilastot",
        ["No plays in this period yet."] = "Ei vielä toistoja tällä aikavälillä.",
        ["Reset listening statistics?"] = "Palautetaanko kuuntelutilastot?", ["Reset"] = "Palauta",
        ["Statistics cleared"] = "Tilastot palautettu", ["Track not available"] = "Kappale ei ole saatavilla",
        ["Unknown artist"] = "Tuntematon esittäjä", ["Unknown album"] = "Tuntematon albumi",
        ["%s listened · %s"] = "%s kuunneltu · %s", ["%d min"] = "%d min", ["%d h"] = "%d h",
        ["%d h %d min"] = "%d h %d min", ["%d d"] = "%d pv", ["%d d %d h"] = "%d pv %d h",
        ["%d song"] = "%d kappale", ["%d songs"] = "%d kappaletta",
        ["%d album"] = "%d albumi", ["%d albums"] = "%d albumia",
        ["%d artist"] = "%d esittäjä", ["%d artists"] = "%d esittäjää",
        ["%d play"] = "%d toisto", ["%d plays"] = "%d toistoa",
    },
    fr = {
        ["Listening stats"] = "Statistiques", ["Period"] = "Période",
        ["Week"] = "Semaine", ["Month"] = "Mois", ["Year"] = "Année", ["All time"] = "Tout",
        ["All artists"] = "Tous les artistes", ["Top albums"] = "Albums les plus écoutés",
        ["Top songs"] = "Morceaux les plus écoutés", ["Reset statistics"] = "Réinitialiser les statistiques",
        ["No plays in this period yet."] = "Aucune lecture sur cette période.",
        ["Reset listening statistics?"] = "Réinitialiser les statistiques ?", ["Reset"] = "Réinitialiser",
        ["Statistics cleared"] = "Statistiques réinitialisées", ["Track not available"] = "Morceau indisponible",
        ["Unknown artist"] = "Artiste inconnu", ["Unknown album"] = "Album inconnu",
        ["%s listened · %s"] = "%s d'écoute · %s", ["%d min"] = "%d min", ["%d h"] = "%d h",
        ["%d h %d min"] = "%d h %d min", ["%d d"] = "%d j", ["%d d %d h"] = "%d j %d h",
        ["%d song"] = "%d morceau", ["%d songs"] = "%d morceaux",
        ["%d album"] = "%d album", ["%d albums"] = "%d albums",
        ["%d artist"] = "%d artiste", ["%d artists"] = "%d artistes",
        ["%d play"] = "%d lecture", ["%d plays"] = "%d lectures",
    },
    it = {
        ["Listening stats"] = "Statistiche", ["Period"] = "Periodo",
        ["Week"] = "Settimana", ["Month"] = "Mese", ["Year"] = "Anno", ["All time"] = "Sempre",
        ["All artists"] = "Tutti gli artisti", ["Top albums"] = "Album più ascoltati",
        ["Top songs"] = "Brani più ascoltati", ["Reset statistics"] = "Ripristina statistiche",
        ["No plays in this period yet."] = "Nessuna riproduzione in questo periodo.",
        ["Reset listening statistics?"] = "Ripristinare le statistiche?", ["Reset"] = "Ripristina",
        ["Statistics cleared"] = "Statistiche ripristinate", ["Track not available"] = "Brano non disponibile",
        ["Unknown artist"] = "Artista sconosciuto", ["Unknown album"] = "Album sconosciuto",
        ["%s listened · %s"] = "%s di ascolto · %s", ["%d min"] = "%d min", ["%d h"] = "%d h",
        ["%d h %d min"] = "%d h %d min", ["%d d"] = "%d g", ["%d d %d h"] = "%d g %d h",
        ["%d song"] = "%d brano", ["%d songs"] = "%d brani",
        ["%d album"] = "%d album", ["%d albums"] = "%d album",
        ["%d artist"] = "%d artista", ["%d artists"] = "%d artisti",
        ["%d play"] = "%d ascolto", ["%d plays"] = "%d ascolti",
    },
    ja = {
        ["Listening stats"] = "再生統計", ["Period"] = "期間",
        ["Week"] = "週間", ["Month"] = "月間", ["Year"] = "年間", ["All time"] = "全期間",
        ["All artists"] = "すべてのアーティスト", ["Top albums"] = "よく再生するアルバム",
        ["Top songs"] = "よく再生する曲", ["Reset statistics"] = "統計をリセット",
        ["No plays in this period yet."] = "この期間の再生履歴はありません。",
        ["Reset listening statistics?"] = "再生統計をリセットしますか？", ["Reset"] = "リセット",
        ["Statistics cleared"] = "統計をリセットしました", ["Track not available"] = "曲を再生できません",
        ["Unknown artist"] = "不明なアーティスト", ["Unknown album"] = "不明なアルバム",
        ["%s listened · %s"] = "%s 再生 · %s", ["%d min"] = "%d分", ["%d h"] = "%d時間",
        ["%d h %d min"] = "%d時間%d分", ["%d d"] = "%d日", ["%d d %d h"] = "%d日%d時間",
        ["%d song"] = "%d曲", ["%d songs"] = "%d曲",
        ["%d album"] = "%dアルバム", ["%d albums"] = "%dアルバム",
        ["%d artist"] = "%d組", ["%d artists"] = "%d組",
        ["%d play"] = "%d回", ["%d plays"] = "%d回",
    },
    ko = {
        ["Listening stats"] = "청취 통계", ["Period"] = "기간",
        ["Week"] = "주간", ["Month"] = "월간", ["Year"] = "연간", ["All time"] = "전체",
        ["All artists"] = "모든 아티스트", ["Top albums"] = "인기 앨범",
        ["Top songs"] = "인기 곡", ["Reset statistics"] = "통계 초기화",
        ["No plays in this period yet."] = "이 기간의 재생 기록이 없습니다.",
        ["Reset listening statistics?"] = "청취 통계를 초기화할까요?", ["Reset"] = "초기화",
        ["Statistics cleared"] = "통계를 초기화했습니다", ["Track not available"] = "곡을 재생할 수 없습니다",
        ["Unknown artist"] = "알 수 없는 아티스트", ["Unknown album"] = "알 수 없는 앨범",
        ["%s listened · %s"] = "%s 청취 · %s", ["%d min"] = "%d분", ["%d h"] = "%d시간",
        ["%d h %d min"] = "%d시간 %d분", ["%d d"] = "%d일", ["%d d %d h"] = "%d일 %d시간",
        ["%d song"] = "%d곡", ["%d songs"] = "%d곡",
        ["%d album"] = "앨범 %d개", ["%d albums"] = "앨범 %d개",
        ["%d artist"] = "아티스트 %d명", ["%d artists"] = "아티스트 %d명",
        ["%d play"] = "%d회 재생", ["%d plays"] = "%d회 재생",
    },
    nl = {
        ["Listening stats"] = "Luisterstatistieken", ["Period"] = "Periode",
        ["Week"] = "Week", ["Month"] = "Maand", ["Year"] = "Jaar", ["All time"] = "Altijd",
        ["All artists"] = "Alle artiesten", ["Top albums"] = "Topalbums",
        ["Top songs"] = "Topnummers", ["Reset statistics"] = "Statistieken herstellen",
        ["No plays in this period yet."] = "Nog niets afgespeeld in deze periode.",
        ["Reset listening statistics?"] = "Luisterstatistieken herstellen?", ["Reset"] = "Herstellen",
        ["Statistics cleared"] = "Statistieken hersteld", ["Track not available"] = "Nummer niet beschikbaar",
        ["Unknown artist"] = "Onbekende artiest", ["Unknown album"] = "Onbekend album",
        ["%s listened · %s"] = "%s geluisterd · %s", ["%d min"] = "%d min", ["%d h"] = "%d uur",
        ["%d h %d min"] = "%d uur %d min", ["%d d"] = "%d d", ["%d d %d h"] = "%d d %d uur",
        ["%d song"] = "%d nummer", ["%d songs"] = "%d nummers",
        ["%d album"] = "%d album", ["%d albums"] = "%d albums",
        ["%d artist"] = "%d artiest", ["%d artists"] = "%d artiesten",
        ["%d play"] = "%d× afgespeeld", ["%d plays"] = "%d× afgespeeld",
    },
    pt = {
        ["Listening stats"] = "Estatísticas", ["Period"] = "Período",
        ["Week"] = "Semana", ["Month"] = "Mês", ["Year"] = "Ano", ["All time"] = "Tudo",
        ["All artists"] = "Todos os artistas", ["Top albums"] = "Álbuns mais tocados",
        ["Top songs"] = "Músicas mais tocadas", ["Reset statistics"] = "Redefinir estatísticas",
        ["No plays in this period yet."] = "Nenhuma reprodução neste período.",
        ["Reset listening statistics?"] = "Redefinir estatísticas?", ["Reset"] = "Redefinir",
        ["Statistics cleared"] = "Estatísticas redefinidas", ["Track not available"] = "Faixa indisponível",
        ["Unknown artist"] = "Artista desconhecido", ["Unknown album"] = "Álbum desconhecido",
        ["%s listened · %s"] = "%s ouvidos · %s", ["%d min"] = "%d min", ["%d h"] = "%d h",
        ["%d h %d min"] = "%d h %d min", ["%d d"] = "%d d", ["%d d %d h"] = "%d d %d h",
        ["%d song"] = "%d música", ["%d songs"] = "%d músicas",
        ["%d album"] = "%d álbum", ["%d albums"] = "%d álbuns",
        ["%d artist"] = "%d artista", ["%d artists"] = "%d artistas",
        ["%d play"] = "%d reprod.", ["%d plays"] = "%d reprod.",
    },
    ru = {
        ["Listening stats"] = "Статистика", ["Period"] = "Период",
        ["Week"] = "Неделя", ["Month"] = "Месяц", ["Year"] = "Год", ["All time"] = "Всё время",
        ["All artists"] = "Все исполнители", ["Top albums"] = "Топ альбомов",
        ["Top songs"] = "Топ песен", ["Reset statistics"] = "Сбросить статистику",
        ["No plays in this period yet."] = "Пока нет прослушиваний за этот период.",
        ["Reset listening statistics?"] = "Сбросить статистику прослушиваний?", ["Reset"] = "Сброс",
        ["Statistics cleared"] = "Статистика сброшена", ["Track not available"] = "Трек недоступен",
        ["Unknown artist"] = "Неизвестный исполнитель", ["Unknown album"] = "Неизвестный альбом",
        ["%s listened · %s"] = "%s · %s", ["%d min"] = "%d мин", ["%d h"] = "%d ч",
        ["%d h %d min"] = "%d ч %d мин", ["%d d"] = "%d д", ["%d d %d h"] = "%d д %d ч",
        ["%d song"] = "%d песня", ["%d songs (few)"] = "%d песни", ["%d songs"] = "%d песен",
        ["%d album"] = "%d альбом", ["%d albums (few)"] = "%d альбома", ["%d albums"] = "%d альбомов",
        ["%d artist"] = "%d артист", ["%d artists (few)"] = "%d артиста", ["%d artists"] = "%d артистов",
        ["%d play"] = "%d прослуш.", ["%d plays (few)"] = "%d прослуш.", ["%d plays"] = "%d прослуш.",
    },
    uk = {
        ["Listening stats"] = "Статистика", ["Period"] = "Період",
        ["Week"] = "Тиждень", ["Month"] = "Місяць", ["Year"] = "Рік", ["All time"] = "Увесь час",
        ["All artists"] = "Усі виконавці", ["Top albums"] = "Топ альбомів",
        ["Top songs"] = "Топ композицій", ["Reset statistics"] = "Скинути статистику",
        ["No plays in this period yet."] = "Ще немає прослуховувань за цей період.",
        ["Reset listening statistics?"] = "Скинути статистику прослуховувань?", ["Reset"] = "Скинути",
        ["Statistics cleared"] = "Статистику скинуто", ["Track not available"] = "Композиція недоступна",
        ["Unknown artist"] = "Невідомий виконавець", ["Unknown album"] = "Невідомий альбом",
        ["%s listened · %s"] = "%s · %s", ["%d min"] = "%d хв", ["%d h"] = "%d год",
        ["%d h %d min"] = "%d год %d хв", ["%d d"] = "%d д", ["%d d %d h"] = "%d д %d год",
        ["%d song"] = "%d композиція", ["%d songs (few)"] = "%d композиції", ["%d songs"] = "%d композицій",
        ["%d album"] = "%d альбом", ["%d albums (few)"] = "%d альбоми", ["%d albums"] = "%d альбомів",
        ["%d artist"] = "%d виконавець", ["%d artists (few)"] = "%d виконавці", ["%d artists"] = "%d виконавців",
        ["%d play"] = "%d прослух.", ["%d plays (few)"] = "%d прослух.", ["%d plays"] = "%d прослух.",
    },
    vi = {
        ["Listening stats"] = "Thống kê nghe", ["Period"] = "Khoảng thời gian",
        ["Week"] = "Tuần", ["Month"] = "Tháng", ["Year"] = "Năm", ["All time"] = "Tất cả",
        ["All artists"] = "Tất cả nghệ sĩ", ["Top albums"] = "Album hàng đầu",
        ["Top songs"] = "Bài hát hàng đầu", ["Reset statistics"] = "Đặt lại thống kê",
        ["No plays in this period yet."] = "Chưa có lượt phát trong khoảng thời gian này.",
        ["Reset listening statistics?"] = "Đặt lại thống kê nghe?", ["Reset"] = "Đặt lại",
        ["Statistics cleared"] = "Đã đặt lại thống kê", ["Track not available"] = "Bài hát không khả dụng",
        ["Unknown artist"] = "Nghệ sĩ không xác định", ["Unknown album"] = "Album không xác định",
        ["%s listened · %s"] = "Nghe %s · %s", ["%d min"] = "%d phút", ["%d h"] = "%d giờ",
        ["%d h %d min"] = "%d giờ %d phút", ["%d d"] = "%d ngày", ["%d d %d h"] = "%d ngày %d giờ",
        ["%d song"] = "%d bài hát", ["%d songs"] = "%d bài hát",
        ["%d album"] = "%d album", ["%d albums"] = "%d album",
        ["%d artist"] = "%d nghệ sĩ", ["%d artists"] = "%d nghệ sĩ",
        ["%d play"] = "%d lượt phát", ["%d plays"] = "%d lượt phát",
    },
    zh_CN = {
        ["Listening stats"] = "收听统计", ["Period"] = "时间范围",
        ["Week"] = "本周", ["Month"] = "本月", ["Year"] = "今年", ["All time"] = "全部",
        ["All artists"] = "全部艺术家", ["Top albums"] = "热门专辑",
        ["Top songs"] = "热门歌曲", ["Reset statistics"] = "重置统计",
        ["No plays in this period yet."] = "此时间段暂无播放记录。",
        ["Reset listening statistics?"] = "重置收听统计？", ["Reset"] = "重置",
        ["Statistics cleared"] = "统计已重置", ["Track not available"] = "歌曲不可用",
        ["Unknown artist"] = "未知艺术家", ["Unknown album"] = "未知专辑",
        ["%s listened · %s"] = "已听 %s · %s", ["%d min"] = "%d 分钟", ["%d h"] = "%d 小时",
        ["%d h %d min"] = "%d 小时 %d 分", ["%d d"] = "%d 天", ["%d d %d h"] = "%d 天 %d 小时",
        ["%d song"] = "%d 首歌曲", ["%d songs"] = "%d 首歌曲",
        ["%d album"] = "%d 张专辑", ["%d albums"] = "%d 张专辑",
        ["%d artist"] = "%d 位艺术家", ["%d artists"] = "%d 位艺术家",
        ["%d play"] = "%d 次播放", ["%d plays"] = "%d 次播放",
    },
}

local function tr(s) return plugin.tr(s, T) end

local function fmt_plural(n, one_k, few_k, many_k)
    local lang = (plugin.language() or "en"):match("^([^_]+)") or "en"
    if lang == "ru" or lang == "uk" then
        local m10, m100 = n % 10, n % 100
        if m10 == 1 and m100 ~= 11 then return string.format(tr(one_k), n) end
        if m10 >= 2 and m10 <= 4 and (m100 < 12 or m100 > 14) then return string.format(tr(few_k), n) end
        return string.format(tr(many_k), n)
    end
    local singular = (lang == "fr" or lang == "pt") and (n <= 1) or (n == 1)
    return string.format(tr(singular and one_k or many_k), n)
end

local function fmt_songs(n) return fmt_plural(n, "%d song", "%d songs (few)", "%d songs") end
local function fmt_albums(n) return fmt_plural(n, "%d album", "%d albums (few)", "%d albums") end
local function fmt_artists(n) return fmt_plural(n, "%d artist", "%d artists (few)", "%d artists") end
local function fmt_plays(n) return fmt_plural(n, "%d play", "%d plays (few)", "%d plays") end

local function fmt_duration(sec)
    local total_min = math.floor(math.max(0, math.floor(sec or 0)) / 60)
    if total_min < 60 then return string.format(tr("%d min"), total_min) end
    local total_h, rem_min = math.floor(total_min / 60), total_min % 60
    if total_h < 100 then
        return rem_min == 0 and string.format(tr("%d h"), total_h) or string.format(tr("%d h %d min"), total_h, rem_min)
    end
    local days, rem_h = math.floor(total_h / 24), total_h % 24
    return rem_h == 0 and string.format(tr("%d d"), days) or string.format(tr("%d d %d h"), days, rem_h)
end

local function fmt_caption(sec, plays) return string.format(tr("%s listened · %s"), fmt_duration(sec), fmt_plays(plays)) end
local function display_artist(s) return (s and s ~= "") and s or tr("Unknown artist") end
local function display_album(s) return (s and s ~= "") and s or tr("Unknown album") end

--------------------------------------------------------------------------------
-- Date, string & path helpers
--------------------------------------------------------------------------------
local function civil_to_days(y, m, d)
    if m <= 2 then y = y - 1 end
    local era = math.floor(y / 400)
    local yoe = y - era * 400
    local mp = m > 2 and (m - 3) or (m + 9)
    local doy = math.floor((153 * mp + 2) / 5) + d - 1
    return era * 146097 + yoe * 365 + math.floor(yoe / 4) - math.floor(yoe / 100) + doy - 719468
end

local function days_to_civil(z)
    z = z + 719468
    local era = math.floor(z / 146097)
    local doe = z - era * 146097
    local yoe = math.floor((doe - math.floor(doe / 1460) + math.floor(doe / 36524) - math.floor(doe / 146096)) / 365)
    local y = yoe + era * 400
    local doy = doe - (365 * yoe + math.floor(yoe / 4) - math.floor(yoe / 100))
    local mp = math.floor((5 * doy + 2) / 153)
    local d = doy - math.floor((153 * mp + 2) / 5) + 1
    local m = mp < 10 and (mp + 3) or (mp - 9)
    if m <= 2 then y = y + 1 end
    return y, m, d
end

local function today_parts(ts)
    local t = os.date("*t", ts or os.time())
    return t.year, t.month, t.day
end

local function ym_key(y, m) return string.format("%04d-%02d", y, m) end
local function parse_ym(ym)
    local y, m = ym:match("^(%d%d%d%d)%-(%d%d)$")
    if y then return tonumber(y), tonumber(m) end
end

local function esc(s)
    if not s or s == "" then return "" end
    return (s:gsub("\\", "\\\\"):gsub("\t", "\\t"):gsub("\n", "\\n"):gsub("\r", "\\r"))
end

local UNESC = { t = "\t", n = "\n", r = "\r", ["\\"] = "\\" }
local function unesc(s)
    if not s or s == "" then return "" end
    return (s:gsub("\\(.)", function(c) return UNESC[c] or ("\\" .. c) end))
end

local function hash16(s)
    local h = 0xcbf29ce484222325
    for i = 1, #s do h = (h ~ s:byte(i)) * 0x100000001b3 end
    return string.format("%016x", h)
end

local function path_dir(p) return p and p:match("^(.+)/[^/]+$") or nil end
local function file_exists(p)
    if not p or p == "" then return false end
    local f = io.open(p, "rb")
    if f then f:close(); return true end
    return false
end

local function is_local_path(p)
    if not p or p == "" then return false end
    if p:match("^[A-Za-z][A-Za-z0-9+.-]*://") then return false end
    return p:sub(1, 1) == "/" or p:sub(1, 2) == "./"
end

local function is_remote_track(p, provider)
    return (provider and provider ~= "") or not is_local_path(p)
end

--------------------------------------------------------------------------------
-- Compact low-memory catalog, all-time totals & two-tier monthly cache
--------------------------------------------------------------------------------
local VALID_PERIODS = { week = true, month = true, year = true, all = true }
local meta = { period = "all", next_id = 1, all_sec = 0, all_plays = 0, months = {} }

-- Interned artist & album IDs
local artist_to_id, artist_names, next_artist_id = {}, {}, 0
local album_to_id, album_names, album_artists, next_album_id = {}, {}, {}, 0

local function intern_artist(name)
    name = name or ""
    local id = artist_to_id[name]
    if id then return id end
    next_artist_id = next_artist_id + 1
    artist_to_id[name] = next_artist_id
    artist_names[next_artist_id] = name
    return next_artist_id
end

local function intern_album(alb, aa)
    if not alb or alb == "" then return 0 end
    aa = aa or ""
    local key = aa .. "\0" .. alb
    local id = album_to_id[key]
    if id then return id end
    next_album_id = next_album_id + 1
    album_to_id[key] = next_album_id
    album_names[next_album_id] = alb
    album_artists[next_album_id] = aa
    return next_album_id
end

-- Dense packed arrays (zero per-track tables; 64-bit Lua 5.5 integers)
local tr_path, tr_title, tr_ids = {}, {}, {} -- tr_ids[tid] = (aid<<42)|(albid<<22)|(lib_id+1)
local tr_aa, tr_rkey = {}, {}                -- sparse: only set when album_artist differs or remote
local id_by_path, id_by_rkey = {}, {}

local all_ps = {}                            -- all_ps[tid] = (plays<<38)|sec
local all_song_count, all_artist_count, all_album_count = 0, 0, 0
local all_artist_plays, all_artist_sec, all_album_plays = {}, {}, {}

local function pack_ids(aid, albid, lib_id)
    local lib = (lib_id or 0) + 1
    if lib < 0 then
        lib = 0 -- -1 (known not in library)
    elseif lib > 0x3FFFFF then
        lib = 1 -- 0 (unknown; re-resolved via get_track_metadata when needed)
    end
    return ((aid or 0) << 42) | ((albid or 0) << 22) | lib
end
local function get_aid(tid) return (tr_ids[tid] or 0) >> 42 end
local function get_albid(tid) return ((tr_ids[tid] or 0) >> 22) & 0xFFFFF end
local function get_lib(tid) return ((tr_ids[tid] or 0) & 0x3FFFFF) - 1 end
local function pack_m(tid, p, sc)
    if p > 0xFFFF then p = 0xFFFF end
    if sc > 0x7FFFFFF then sc = 0x7FFFFFF end
    return (tid << 43) | (p << 27) | sc
end

-- Monthly cache (each entry is 1 packed 64-bit integer: (tid<<43)|(p<<27)|sec):
-- Boundary months (at most 3: today_ym, prev_ym, year_cutoff_ym):
--   { boundary = true, days = { [d] = { packed, ... } } }
-- Interior months (strictly inside 365-day window):
--   { boundary = false, flat = { packed, ... } }
local month_cache = {}
local last_checked_ym = nil

local dirty_meta = false
local dirty_t_shards, dirty_a_shards, dirty_months = {}, {}, {}
local last_flush_wall = os.time()

local plays_version = 0
local last_caption_refresh_wall = os.time()
local live_sec_unrendered = 0

local catalog_ready = false
local bg_loader = { phase = "t", idx = 0, month_list = nil, months_scanned = false, tid_limit_logged = false }
local pending_deltas = {}
local summary_cache = {}

local function invalidate_summaries()
    plays_version = plays_version + 1
    summary_cache = {}
end

local function track_artist_name(tid) return artist_names[get_aid(tid)] or "" end

local function track_key_for_lookup(path, title, artist, provider, track_id, remote)
    if not remote and is_local_path(path) then return nil, path end
    if provider and provider ~= "" and track_id and track_id ~= "" then
        return "r:" .. provider .. ":" .. track_id, nil
    end
    return "u:" .. (path or "") .. "\t" .. (artist or "") .. "\t" .. (title or ""), nil
end

local function lookup_tid(rkey, lpath)
    if lpath then return id_by_path[lpath] end
    if rkey then return id_by_rkey[rkey] end
    return nil
end

local function add_all_time_counters(tid, add_p, add_s)
    if not tr_path[tid] then return end
    local cur = all_ps[tid] or 0
    local old_p, old_s = cur >> 38, cur & 0x3FFFFFFFFF
    local new_p, new_s = old_p + add_p, old_s + add_s
    if new_p < 0 then new_p = 0 elseif new_p > 0x1FFFFFF then new_p = 0x1FFFFFF end
    if new_s < 0 then new_s = 0 elseif new_s > 0x3FFFFFFFFF then new_s = 0x3FFFFFFFFF end
    all_ps[tid] = (new_p > 0 or new_s > 0) and ((new_p << 38) | new_s) or nil
    if old_p == 0 and new_p > 0 then all_song_count = all_song_count + 1
    elseif old_p > 0 and new_p == 0 then all_song_count = math.max(0, all_song_count - 1) end
    local aid = get_aid(tid)
    if aid > 0 then
        if add_p ~= 0 then
            local oa = all_artist_plays[aid] or 0
            local na = oa + add_p
            all_artist_plays[aid] = na > 0 and na or nil
            if oa == 0 and na > 0 then all_artist_count = all_artist_count + 1
            elseif oa > 0 and na == 0 then all_artist_count = math.max(0, all_artist_count - 1) end
        end
        if add_s ~= 0 then
            local nas = (all_artist_sec[aid] or 0) + add_s
            all_artist_sec[aid] = nas > 0 and nas or nil
        end
    end
    local albid = get_albid(tid)
    if albid > 0 and add_p ~= 0 then
        local oal = all_album_plays[albid] or 0
        local nal = oal + add_p
        all_album_plays[albid] = nal > 0 and nal or nil
        if oal == 0 and nal > 0 then all_album_count = all_album_count + 1
        elseif oal > 0 and nal == 0 then all_album_count = math.max(0, all_album_count - 1) end
    end
end

local function rebuild_all_time_counters()
    all_song_count, all_artist_count, all_album_count = 0, 0, 0
    all_artist_plays, all_artist_sec, all_album_plays = {}, {}, {}
    for tid, ps in pairs(all_ps) do
        if tr_path[tid] then
            local p = ps >> 38
            if p > 0 then
                all_song_count = all_song_count + 1
                local aid = get_aid(tid)
                if aid > 0 then
                    if not all_artist_plays[aid] then all_artist_count = all_artist_count + 1 end
                    all_artist_plays[aid] = (all_artist_plays[aid] or 0) + p
                    all_artist_sec[aid] = (all_artist_sec[aid] or 0) + (ps & 0x3FFFFFFFFF)
                end
                local albid = get_albid(tid)
                if albid > 0 then
                    if not all_album_plays[albid] then all_album_count = all_album_count + 1 end
                    all_album_plays[albid] = (all_album_plays[albid] or 0) + p
                end
            end
        end
    end
end

local function register_track(tid, path, title, artist, album, album_artist, lib_id, rkey)
    local aid = intern_artist(artist)
    local aa = (album_artist and album_artist ~= "" and album_artist ~= artist) and album_artist or nil
    local eff_aa = aa or (artist or "")
    local albid = intern_album(album, eff_aa)
    tr_path[tid] = path or ""
    tr_title[tid] = title or ""
    tr_ids[tid] = pack_ids(aid, albid, lib_id or 0)
    tr_aa[tid] = aa
    tr_rkey[tid] = rkey
    if rkey then
        id_by_rkey[rkey] = tid
    elseif is_local_path(path) then
        id_by_path[path] = tid
    else
        local uk = "u:" .. (path or "") .. "\t" .. (artist or "") .. "\t" .. (title or "")
        tr_rkey[tid] = uk
        id_by_rkey[uk] = tid
    end
    if tid >= meta.next_id then meta.next_id = tid + 1 end
end

-- Canonical schema: tid \t path \t title \t artist \t album \t album_artist \t lib_id [\t rkey]
local function load_track_shard(raw)
    for line in raw:gmatch("[^\n]+") do
        local p1 = line:find("\t", 1, true)
        if p1 then
            local tid = tonumber(line:sub(1, p1 - 1))
            local p2 = (tid and tid >= 1 and tid <= C.MAX_TRACK_ID) and line:find("\t", p1 + 1, true)
            if p2 then
                local p3 = line:find("\t", p2 + 1, true)
                local p4 = p3 and line:find("\t", p3 + 1, true)
                local p5 = p4 and line:find("\t", p4 + 1, true)
                local p6 = p5 and line:find("\t", p5 + 1, true)
                local p7 = p6 and line:find("\t", p6 + 1, true)
                local path = unesc(line:sub(p1 + 1, p2 - 1))
                local title = p3 and unesc(line:sub(p2 + 1, p3 - 1)) or unesc(line:sub(p2 + 1))
                local art = p4 and unesc(line:sub(p3 + 1, p4 - 1)) or (p3 and unesc(line:sub(p3 + 1)) or "")
                local alb = p5 and unesc(line:sub(p4 + 1, p5 - 1)) or (p4 and unesc(line:sub(p4 + 1)) or "")
                local aa = p6 and unesc(line:sub(p5 + 1, p6 - 1)) or (p5 and unesc(line:sub(p5 + 1)) or "")
                local lid = p7 and (tonumber(line:sub(p6 + 1, p7 - 1)) or 0) or (p6 and (tonumber(line:sub(p6 + 1)) or 0) or 0)
                local rk = (p7 and p7 < #line) and unesc(line:sub(p7 + 1)) or nil
                register_track(tid, path, title, art, alb, aa, lid, rk)
            end
        end
    end
end

local function load_all_shard(raw)
    for line in raw:gmatch("[^\n]+") do
        local tid_s, p_s, s_s = line:match("^([^\t]+)\t([^\t]+)\t([^\t]+)$")
        local tid = tonumber(tid_s)
        if tid then
            local p, sc = tonumber(p_s) or 0, tonumber(s_s) or 0
            if p > 0 or sc > 0 then add_all_time_counters(tid, p, sc) end
        end
    end
end

local function is_boundary_month(ym)
    local y, m, d = today_parts()
    local cur = ym_key(y, m)
    local prev = (m == 1) and ym_key(y - 1, 12) or ym_key(y, m - 1)
    local sy, sm = days_to_civil(civil_to_days(y, m, d) - 364)
    return ym == cur or ym == prev or ym == ym_key(sy, sm)
end

local function recent_year_months()
    local y, m, d = today_parts()
    local sy, sm = days_to_civil(civil_to_days(y, m, d) - 364)
    local out, cy, cm = {}, sy, sm
    while cy < y or (cy == y and cm <= m) do
        local ym = ym_key(cy, cm)
        if meta.months[ym] then out[#out + 1] = ym end
        cm = cm + 1
        if cm > 12 then cm = 1; cy = cy + 1 end
    end
    return out
end

local function collapse_days_to_flat(days)
    local acc = {}
    for _, arr in pairs(days) do
        for i = 1, #arr do
            local v = arr[i]
            local tid = v >> 43
            local cur = acc[tid] or 0
            local p = (cur >> 27) + ((v >> 27) & 0xFFFF)
            local sc = (cur & 0x7FFFFFF) + (v & 0x7FFFFFF)
            if p > 0xFFFF then p = 0xFFFF end
            if sc > 0x7FFFFFF then sc = 0x7FFFFFF end
            acc[tid] = (p << 27) | sc
        end
    end
    local flat, k = {}, 0
    for tid, ps in pairs(acc) do
        if ps > 0 then k = k + 1; flat[k] = (tid << 43) | ps end
    end
    return flat
end

local function maintain_month_cache()
    local y, m = today_parts()
    local cur = ym_key(y, m)
    if last_checked_ym == cur then return end
    last_checked_ym = cur
    local keep = {}
    for _, ym in ipairs(recent_year_months()) do keep[ym] = true end
    for ym, mb in pairs(month_cache) do
        if not keep[ym] and not dirty_months[ym] then
            month_cache[ym] = nil
        elseif mb.boundary and not is_boundary_month(ym) and not dirty_months[ym] then
            month_cache[ym] = { boundary = false, flat = collapse_days_to_flat(mb.days) }
        end
    end
end

local function load_month(ym, force_boundary)
    maintain_month_cache()
    local existing = month_cache[ym]
    if existing and (not force_boundary or existing.boundary) then return existing end
    local boundary = force_boundary or is_boundary_month(ym)
    local raw = meta.months[ym] and plugin.storage.get("m:" .. ym) or nil

    if boundary then
        local days = {}
        if raw and raw ~= "" then
            for line in raw:gmatch("[^\n]+") do
                local d_s, tid_s, p_s, s_s = line:match("^(%d+)\t(%d+)\t(%d+)\t(%d+)$")
                local d, tid = tonumber(d_s), tonumber(tid_s)
                if d and d >= 1 and d <= 31 and tid and tid >= 1 and tid <= C.MAX_TRACK_ID then
                    local p, sc = tonumber(p_s) or 0, tonumber(s_s) or 0
                    if p > 0 or sc > 0 then
                        local arr = days[d]
                        if not arr then arr = {}; days[d] = arr end
                        arr[#arr + 1] = pack_m(tid, p, sc)
                    end
                end
            end
        end
        local mb = { boundary = true, days = days }
        month_cache[ym] = mb
        return mb
    end

    -- Interior month: parse into ONE temporary packed map, then store 1 integer per track.
    local acc = {}
    if raw and raw ~= "" then
        for line in raw:gmatch("[^\n]+") do
            local tid_s, p_s, s_s = line:match("^%d+\t(%d+)\t(%d+)\t(%d+)$")
            local tid = tonumber(tid_s)
            if tid and tid >= 1 and tid <= C.MAX_TRACK_ID then
                local p, sc = tonumber(p_s) or 0, tonumber(s_s) or 0
                if p > 0 or sc > 0 then
                    local cur = acc[tid] or 0
                    local np = (cur >> 27) + p
                    local ns = (cur & 0x7FFFFFF) + sc
                    if np > 0xFFFF then np = 0xFFFF end
                    if ns > 0x7FFFFFF then ns = 0x7FFFFFF end
                    acc[tid] = (np << 27) | ns
                end
            end
        end
    end
    local flat, k = {}, 0
    for tid, ps in pairs(acc) do
        k = k + 1; flat[k] = (tid << 43) | ps
    end
    local mb = { boundary = false, flat = flat }
    month_cache[ym] = mb
    return mb
end

local function sorted_month_list()
    local list = {}
    for ym in pairs(meta.months) do list[#list + 1] = ym end
    table.sort(list)
    return list
end

local function load_meta()
    local raw = plugin.storage.get("meta")
    if not raw or raw == "" then return end
    for line in raw:gmatch("[^\n]+") do
        local k, v = line:match("^([^=]+)=(.*)$")
        if k == "period" and VALID_PERIODS[v] then meta.period = v
        elseif k == "next_id" then local n = tonumber(v); if n and n >= 1 then meta.next_id = math.floor(n) end
        elseif k == "all_sec" then local n = tonumber(v); if n and n >= 0 then meta.all_sec = math.floor(n) end
        elseif k == "all_plays" then local n = tonumber(v); if n and n >= 0 then meta.all_plays = math.floor(n) end
        elseif k == "months" and v ~= "" then
            for ym in v:gmatch("[^,]+") do if parse_ym(ym) then meta.months[ym] = true end end
        end
    end
end

local ensure_track, record_delta_on_day -- forward declarations

local function apply_pending_deltas()
    if #pending_deltas == 0 then return end
    local batch = pending_deltas
    pending_deltas = {}
    for i = 1, #batch do
        local it = batch[i]
        local tid = ensure_track(it.rkey, it.path, it.title, it.artist,
                                 it.album, it.album_artist, it.is_remote, it.lib_id)
        if tid then record_delta_on_day(tid, it.sec, it.plays, it.y, it.m, it.d) end
    end
end

local function discover_month_keys_once()
    if bg_loader.months_scanned then return end
    bg_loader.months_scanned = true
    local keys = plugin.storage.list("m:")
    if type(keys) == "table" then
        for i = 1, #keys do
            local ym = keys[i]:match("^m:(%d%d%d%d%-%d%d)$")
            if ym then meta.months[ym] = true end
        end
    end
end

-- Loads at most ONE non-empty shard (or ONE recent month) per tick.
local function bg_load_step()
    if bg_loader.phase == "done" then return false end
    if bg_loader.phase == "t" then
        while bg_loader.phase == "t" and bg_loader.idx < C.TRACK_SHARDS do
            local s = bg_loader.idx
            bg_loader.idx = s + 1
            local raw = plugin.storage.get("t:" .. s)
            if bg_loader.idx >= C.TRACK_SHARDS then bg_loader.phase = "a"; bg_loader.idx = 0 end
            if raw and raw ~= "" then load_track_shard(raw); collectgarbage("step", 64); return true end
        end
    end
    if bg_loader.phase == "a" then
        while bg_loader.phase == "a" and bg_loader.idx < C.ALL_SHARDS do
            local s = bg_loader.idx
            bg_loader.idx = s + 1
            local raw = plugin.storage.get("a:" .. s)
            if raw and raw ~= "" then load_all_shard(raw) end
            if bg_loader.idx >= C.ALL_SHARDS then
                catalog_ready = true
                apply_pending_deltas()
                invalidate_summaries()
                discover_month_keys_once()
                bg_loader.month_list = recent_year_months()
                bg_loader.phase = "m"
                bg_loader.idx = 1
                collectgarbage("step", 64)
                return true
            end
            if raw and raw ~= "" then collectgarbage("step", 64); return true end
        end
    end
    if bg_loader.phase == "m" then
        local mlist = bg_loader.month_list or {}
        while bg_loader.idx <= #mlist do
            local ym = mlist[bg_loader.idx]
            bg_loader.idx = bg_loader.idx + 1
            if not month_cache[ym] then
                load_month(ym, false)
                invalidate_summaries()
                collectgarbage("step", 64)
                return true
            end
        end
        bg_loader.phase = "done"
    end
    return false
end

local function load_catalog_with_budget(budget_sec)
    if catalog_ready then return true end
    local t0 = os.clock()
    while not catalog_ready do
        bg_load_step()
        if catalog_ready then return true end
        if (os.clock() - t0) >= budget_sec then return false end
    end
    return true
end

local function load_all_catalog_sync()
    while not catalog_ready do bg_load_step() end
end

--------------------------------------------------------------------------------
-- Serialization & ordered 2 MiB eviction (no value truncation)
--------------------------------------------------------------------------------
local function serialize_meta()
    return table.concat({
        "period=" .. meta.period,
        "next_id=" .. tostring(meta.next_id),
        "all_sec=" .. tostring(meta.all_sec),
        "all_plays=" .. tostring(meta.all_plays),
        "months=" .. table.concat(sorted_month_list(), ","),
    }, "\n")
end

local function serialize_t_shard(shard)
    local lines = {}
    for tid, path in pairs(tr_path) do
        if tid % C.TRACK_SHARDS == shard then
            local albid = get_albid(tid)
            local alb = albid > 0 and (album_names[albid] or "") or ""
            local cols = {
                tostring(tid), esc(path), esc(tr_title[tid]), esc(track_artist_name(tid)),
                esc(alb), esc(tr_aa[tid] or ""), tostring(get_lib(tid)),
            }
            local rk = tr_rkey[tid]
            if rk and rk:sub(1, 2) == "r:" then cols[8] = esc(rk) end
            lines[#lines + 1] = table.concat(cols, "\t")
        end
    end
    return table.concat(lines, "\n")
end

local function serialize_a_shard(shard)
    local lines = {}
    for tid, ps in pairs(all_ps) do
        if tid % C.ALL_SHARDS == shard and ps > 0 then
            lines[#lines + 1] = tid .. "\t" .. (ps >> 38) .. "\t" .. (ps & 0x3FFFFFFFFF)
        end
    end
    return table.concat(lines, "\n")
end

local function serialize_month(ym)
    local mb = month_cache[ym]
    if not mb or not mb.boundary then return "" end
    local lines = {}
    for day = 1, 31 do
        local arr = mb.days[day]
        if arr then
            for i = 1, #arr do
                local v = arr[i]
                local p, sc = (v >> 27) & 0xFFFF, v & 0x7FFFFFF
                if p > 0 or sc > 0 then
                    lines[#lines + 1] = day .. "\t" .. (v >> 43) .. "\t" .. p .. "\t" .. sc
                end
            end
        end
    end
    return table.concat(lines, "\n")
end

local session = nil

local function save_meta_now()
    local ok = plugin.storage.set("meta", serialize_meta())
    if ok then dirty_meta = false end
    return ok
end

local function evict_oldest_month(protected_ym)
    discover_month_keys_once()
    for _, ym in ipairs(sorted_month_list()) do
        if ym ~= protected_ym then
            plugin.storage.delete("m:" .. ym)
            meta.months[ym] = nil
            month_cache[ym] = nil
            dirty_months[ym] = nil
            dirty_meta = true
            invalidate_summaries()
            return true
        end
    end
    return false
end

local function evict_unreferenced_single_plays()
    load_all_catalog_sync()
    discover_month_keys_once()
    local referenced = {}
    if session and session.tid then referenced[session.tid] = true end
    for ym in pairs(meta.months) do
        local mb = month_cache[ym]
        if mb then
            if mb.boundary then
                for _, arr in pairs(mb.days) do
                    for i = 1, #arr do referenced[arr[i] >> 43] = true end
                end
            else
                local flat = mb.flat
                for i = 1, #flat do referenced[flat[i] >> 43] = true end
            end
        else
            -- Scan older uncached months directly from storage without caching them.
            local raw = plugin.storage.get("m:" .. ym)
            if raw then
                for line in raw:gmatch("[^\n]+") do
                    local tid = tonumber(line:match("^[^\t]+\t([^\t]+)"))
                    if tid then referenced[tid] = true end
                end
            end
        end
    end

    local touched_t, touched_a, pruned = {}, {}, 0
    for tid, path in pairs(tr_path) do
        local ps = all_ps[tid] or 0
        local p = ps >> 38
        if p <= 1 and not referenced[tid] then
            meta.all_plays = math.max(0, meta.all_plays - p)
            meta.all_sec = math.max(0, meta.all_sec - (ps & 0x3FFFFFFFFF))
            if tr_rkey[tid] then id_by_rkey[tr_rkey[tid]] = nil
            else id_by_path[path] = nil end
            tr_path[tid], tr_title[tid], tr_ids[tid] = nil, nil, nil
            tr_aa[tid], tr_rkey[tid], all_ps[tid] = nil, nil, nil
            touched_t[tid % C.TRACK_SHARDS] = true
            touched_a[tid % C.ALL_SHARDS] = true
            pruned = pruned + 1
        end
    end
    if pruned == 0 then return false end
    rebuild_all_time_counters()
    invalidate_summaries()

    local function write_compacted(prefix, touched, dirty_tbl, ser_fn)
        for sh in pairs(touched) do
            local val = ser_fn(sh)
            if val == "" then
                plugin.storage.delete(prefix .. sh); dirty_tbl[sh] = nil
            elseif plugin.storage.set(prefix .. sh, val) then
                dirty_tbl[sh] = nil
            else
                dirty_tbl[sh] = true
            end
        end
    end
    write_compacted("t:", touched_t, dirty_t_shards, serialize_t_shard)
    write_compacted("a:", touched_a, dirty_a_shards, serialize_a_shard)
    dirty_meta = true
    save_meta_now()
    return true
end

local function storage_set_with_eviction(key, val, protected_ym)
    if val == "" then plugin.storage.delete(key); return true end
    if plugin.storage.set(key, val) then return true end
    while evict_oldest_month(protected_ym) do
        save_meta_now()
        if plugin.storage.set(key, val) then return true end
    end
    if evict_unreferenced_single_plays() and plugin.storage.set(key, val) then
        return true
    end
    print("[ListeningStats] storage full: failed to save key " .. tostring(key) .. " (" .. tostring(#val) .. " B)")
    return false
end

local function flush_storage(flush_all)
    if not catalog_ready then
        if dirty_meta then save_meta_now() end
        return
    end
    if not dirty_meta and not next(dirty_t_shards) and not next(dirty_a_shards) and not next(dirty_months) then
        return
    end
    local cur_ym = ym_key(today_parts())
    local budget, written = flush_all and 1000 or 2, 0
    for sh in pairs(dirty_t_shards) do
        if written >= budget then return end
        if storage_set_with_eviction("t:" .. sh, serialize_t_shard(sh), cur_ym) then dirty_t_shards[sh] = nil end
        written = written + 1
    end
    for sh in pairs(dirty_a_shards) do
        if written >= budget then return end
        if storage_set_with_eviction("a:" .. sh, serialize_a_shard(sh), cur_ym) then dirty_a_shards[sh] = nil end
        written = written + 1
    end
    for ym in pairs(dirty_months) do
        if written >= budget then return end
        local val = serialize_month(ym)
        if val ~= "" then
            meta.months[ym] = true; dirty_meta = true
            if storage_set_with_eviction("m:" .. ym, val, cur_ym) then dirty_months[ym] = nil end
        else
            dirty_months[ym] = nil
        end
        written = written + 1
    end
    if dirty_meta and storage_set_with_eviction("meta", serialize_meta(), cur_ym) then
        dirty_meta = false
    end
    last_flush_wall = os.time()
end

--------------------------------------------------------------------------------
-- Track creation (deferred >= 10 s) & delta recording
--------------------------------------------------------------------------------
ensure_track = function(rkey, path, title, artist, album, album_artist, is_remote, known_lib_id)
    local lpath = (not is_remote and is_local_path(path)) and path or nil
    local tid = lookup_tid(rkey, lpath)
    local lib_id, aa = known_lib_id or 0, album_artist or ""
    if lpath then
        local cur_lib = tid and get_lib(tid) or 0
        local cur_aa = tid and (tr_aa[tid] or "") or ""
        if cur_lib > 0 and (aa ~= "" or cur_aa ~= "") then
            lib_id = cur_lib
            if aa == "" then aa = cur_aa end
        else
            local ok, md = pcall(plugin.get_track_metadata, path)
            if ok and type(md) == "table" then
                if md.id and md.id > 0 then lib_id = md.id end
                if md.album_artist and md.album_artist ~= "" then aa = md.album_artist end
            end
        end
    end
    if tid then
        local changed, group_changed = false, false
        local aid, albid, cur_lib = get_aid(tid), get_albid(tid), get_lib(tid)
        if title and title ~= "" and tr_title[tid] ~= title then tr_title[tid] = title; changed = true end
        local cur_art = artist_names[aid] or ""
        if artist and artist ~= "" and cur_art ~= artist then
            aid = intern_artist(artist); cur_art = artist; changed = true; group_changed = true
        end
        local cur_alb = albid > 0 and (album_names[albid] or "") or ""
        local eff_alb = (album and album ~= "") and album or cur_alb
        if eff_alb ~= cur_alb then changed = true; group_changed = true end
        local norm_aa = (aa ~= "" and aa ~= cur_art) and aa or nil
        if aa ~= "" and tr_aa[tid] ~= norm_aa then tr_aa[tid] = norm_aa; changed = true; group_changed = true end
        local packed_lib = (lib_id > 0 and lib_id <= C.MAX_PACKED_LIB_ID) and lib_id or 0
        if packed_lib > 0 and cur_lib ~= packed_lib then cur_lib = packed_lib; changed = true end
        if group_changed then
            albid = intern_album(eff_alb, tr_aa[tid] or cur_art)
            tr_ids[tid] = pack_ids(aid, albid, cur_lib)
            rebuild_all_time_counters()
            invalidate_summaries()
        elseif changed then
            tr_ids[tid] = pack_ids(aid, albid, cur_lib)
        end
        if changed then dirty_t_shards[tid % C.TRACK_SHARDS] = true end
        return tid
    end
    if meta.next_id > C.MAX_TRACK_ID then
        if not bg_loader.tid_limit_logged then
            bg_loader.tid_limit_logged = true
            print("[ListeningStats] track ID limit reached (" .. C.MAX_TRACK_ID .. "); new tracks will not be recorded")
        end
        return nil
    end
    tid = meta.next_id
    meta.next_id = tid + 1
    dirty_meta = true
    register_track(tid, path, title, artist, album, aa, lib_id, rkey)
    dirty_t_shards[tid % C.TRACK_SHARDS] = true
    return tid
end

record_delta_on_day = function(tid, add_sec, add_play, y, m, d)
    if add_sec <= 0 and add_play <= 0 then return end
    local ym = ym_key(y, m)
    local mb = load_month(ym, true)
    local arr = mb.days[d]
    if not arr then arr = {}; mb.days[d] = arr end
    local found = false
    for i = 1, #arr do
        local v = arr[i]
        if (v >> 43) == tid then
            arr[i] = pack_m(tid, ((v >> 27) & 0xFFFF) + add_play, (v & 0x7FFFFFF) + add_sec)
            found = true
            break
        end
    end
    if not found then arr[#arr + 1] = pack_m(tid, add_play, add_sec) end
    if add_sec > 0 then
        meta.all_sec = meta.all_sec + add_sec
        live_sec_unrendered = live_sec_unrendered + add_sec
        for _, scache in pairs(summary_cache) do scache.total_sec = scache.total_sec + add_sec end
    end
    if add_play > 0 then meta.all_plays = meta.all_plays + add_play end
    add_all_time_counters(tid, add_play, add_sec)
    meta.months[ym] = true
    dirty_months[ym] = true
    dirty_a_shards[tid % C.ALL_SHARDS] = true
    dirty_meta = true
    if add_play > 0 then invalidate_summaries() end
end

--------------------------------------------------------------------------------
-- Playback tracking engine
--------------------------------------------------------------------------------
local timer_handle = nil

local function start_session(title, artist, album, duration, provider, track_id, primary_artist, picked_up)
    local path = plugin.get_current_track_path() or ""
    local eff_artist = (primary_artist and primary_artist ~= "") and primary_artist or (artist or "")
    local eff_title = (title and title ~= "") and title or (path:match("([^/]+)$") or path)
    if eff_title == "" and path == "" then session = nil; return end
    local remote = is_remote_track(path, provider)
    local rkey, lpath = track_key_for_lookup(path, eff_title, eff_artist, provider, track_id, remote)
    session = {
        tid = catalog_ready and lookup_tid(rkey, lpath) or nil,
        rkey = rkey, path = path, title = eff_title, artist = eff_artist, album = album or "",
        is_remote = remote, duration = tonumber(duration) or 0,
        active = not picked_up or (plugin.is_playing() == true and plugin.is_paused() ~= true),
        last_wall = os.time(), last_pos = picked_up and (tonumber(plugin.get_position()) or 0) or 0,
        listened = 0, uncommitted_sec = 0, counted = false,
    }
end

local function commit_or_credit_session(dt, cur_pos)
    if not session or session.untracked or dt <= 0 then return end
    if dt > C.SAMPLE_CAP then dt = C.SAMPLE_CAP end
    if cur_pos ~= nil and session.last_pos ~= nil and dt >= 2 and math.abs(cur_pos - session.last_pos) < 0.05 then
        return
    end
    session.listened = session.listened + dt
    local dur = session.duration
    local threshold = (dur and dur > 0) and math.min(dur / 2, 240) or 30
    local y, m, d = today_parts()

    if not session.tid then
        session.uncommitted_sec = session.uncommitted_sec + dt
        if session.listened < C.MIN_TRACK_CATALOG_SEC then return end
        local add_play = (not session.counted and session.listened >= threshold) and 1 or 0
        if add_play == 1 then session.counted = true end
        local sec = session.uncommitted_sec
        session.uncommitted_sec = 0
        if catalog_ready then
            local tid = ensure_track(session.rkey, session.path, session.title, session.artist,
                                     session.album, "", session.is_remote, 0)
            if tid then
                session.tid = tid
                record_delta_on_day(tid, sec, add_play, y, m, d)
            else
                session.untracked = true
            end
        else
            local lib_id, aa = 0, ""
            if not session.is_remote and is_local_path(session.path) then
                local ok, md = pcall(plugin.get_track_metadata, session.path)
                if ok and type(md) == "table" then
                    if md.id and md.id > 0 then lib_id = md.id end
                    if md.album_artist and md.album_artist ~= "" then aa = md.album_artist end
                end
            end
            pending_deltas[#pending_deltas + 1] = {
                rkey = session.rkey, path = session.path, title = session.title, artist = session.artist,
                album = session.album, album_artist = aa, is_remote = session.is_remote,
                lib_id = lib_id, sec = sec, plays = add_play, y = y, m = m, d = d,
            }
        end
        return
    end

    local add_play = (not session.counted and session.listened >= threshold) and 1 or 0
    if add_play == 1 then session.counted = true end
    record_delta_on_day(session.tid, dt, add_play, y, m, d)
end

local function sample_session(allow_credit, closing)
    if not session then return end
    local now = os.time()
    local dt = math.max(0, now - session.last_wall)
    if not session.is_remote and session.path:sub(1, 1) == "/" and plugin.get_playback_progress then
        local ok, prog = pcall(plugin.get_playback_progress, session.path)
        if ok and type(prog) == "table" then
            if prog.duration and prog.duration > 0 then session.duration = prog.duration end
            local playing_now = prog.playing and not prog.paused and prog.terminal == "active"
            local eof = prog.terminal == "natural_eof"
            if allow_credit and session.active and (playing_now or eof or closing) and dt > 0 then
                commit_or_credit_session(dt, prog.position)
            end
            session.last_pos = prog.position or session.last_pos
            session.last_wall = now
            session.active = playing_now and not eof
            return
        end
        if closing and allow_credit and session.active and dt > 0 then commit_or_credit_session(dt, nil) end
        session.last_wall = now
        session.active = false
        return
    end
    local playing_now = (plugin.is_playing() == true) and (plugin.is_paused() ~= true)
    local dur = tonumber(plugin.get_duration()) or 0
    if dur > 0 and session.duration <= 0 then session.duration = dur end
    local pos = tonumber(plugin.get_position())
    if allow_credit and session.active and (playing_now or closing) and dt > 0 then
        commit_or_credit_session(dt, pos)
    end
    if pos ~= nil then session.last_pos = pos end
    session.last_wall = now
    session.active = playing_now
end

local render_main, main_handle

--------------------------------------------------------------------------------
-- Bounded top-K selection (O(K) memory) & period aggregation
--------------------------------------------------------------------------------
-- Min-heap top-K selection over integer IDs (zero per-item wrapper allocations).
-- When sec_tbl == false, plays_tbl holds packed (plays<<38)|sec integers.
local function top_k_ids(plays_tbl, sec_tbl, name_fn, k, filter_fn)
    local heap, n = {}, 0
    local packed = (sec_tbl == false)
    local function better(a, b)
        local pa, pb = plays_tbl[a] or 0, plays_tbl[b] or 0
        if pa ~= pb then return pa > pb end
        if not packed then
            local sa, sb = (sec_tbl and sec_tbl[a] or 0), (sec_tbl and sec_tbl[b] or 0)
            if sa ~= sb then return sa > sb end
        end
        return name_fn(a) < name_fn(b)
    end
    local function sift_up(i)
        while i > 1 do
            local p = i >> 1
            if better(heap[p], heap[i]) then heap[p], heap[i] = heap[i], heap[p]; i = p else break end
        end
    end
    local function sift_down(i)
        while true do
            local l, r, worst = i * 2, i * 2 + 1, i
            if l <= n and better(heap[worst], heap[l]) then worst = l end
            if r <= n and better(heap[worst], heap[r]) then worst = r end
            if worst ~= i then heap[i], heap[worst] = heap[worst], heap[i]; i = worst else break end
        end
    end
    for id, val in pairs(plays_tbl) do
        local p = packed and (val >> 38) or val
        if p and p > 0 and (not filter_fn or filter_fn(id)) then
            if n < k then
                n = n + 1; heap[n] = id; sift_up(n)
            elseif better(id, heap[1]) then
                heap[1] = id; sift_down(1)
            end
        end
    end
    table.sort(heap, better)
    return heap
end

local function period_window(period)
    local y, m, d = today_parts()
    local today_serial = civil_to_days(y, m, d)
    local span = (period == "week") and 7 or (period == "month" and 30 or 365)
    local sy, sm, sd = days_to_civil(today_serial - (span - 1))
    return y, m, d, today_serial, sy, sm, sd
end

-- Iterates every (tid, plays, sec) in a rolling period across cached months.
local function for_each_period_slice(period, load_budget_sec, fn)
    local y, m, d, _, sy, sm, sd = period_window(period)
    local t0, partial = load_budget_sec and os.clock() or nil, false
    local cy, cm = sy, sm
    while cy < y or (cy == y and cm <= m) do
        local ym = ym_key(cy, cm)
        if meta.months[ym] then
            local mb = month_cache[ym]
            if not mb then
                if t0 and (os.clock() - t0) >= load_budget_sec then partial = true; break end
                mb = load_month(ym, false)
                if t0 and (os.clock() - t0) >= load_budget_sec then partial = true end
            end
            local is_start = (cy == sy and cm == sm)
            local is_end = (cy == y and cm == m)
            if not mb.boundary then
                local flat = mb.flat
                for i = 1, #flat do
                    local v = flat[i]
                    fn(v >> 43, (v >> 27) & 0xFFFF, v & 0x7FFFFFF)
                end
            else
                local d_from = is_start and sd or 1
                local d_to = is_end and d or 31
                for day = d_from, d_to do
                    local arr = mb.days[day]
                    if arr then
                        for i = 1, #arr do
                            local v = arr[i]
                            fn(v >> 43, (v >> 27) & 0xFFFF, v & 0x7FFFFFF)
                        end
                    end
                end
            end
            if partial then break end
        end
        cm = cm + 1
        if cm > 12 then cm = 1; cy = cy + 1 end
    end
    return partial
end

local function artist_name_by_id(aid) return artist_names[aid] or "" end
local function album_sort_key(albid) return (album_names[albid] or "") .. "\0" .. (album_artists[albid] or "") end
local function song_sort_key(tid) return (tr_title[tid] or "") .. "\0" .. track_artist_name(tid) end

local function compute_period_summary(period, load_budget_sec)
    load_catalog_with_budget(load_budget_sec or C.OPEN_LOAD_BUDGET_SEC)
    local _, _, _, today_serial = period_window(period)
    local cached = summary_cache[period]
    if cached and cached.ver == plays_version and cached.day == today_serial then return cached end

    if period == "all" then
        local ids = top_k_ids(all_artist_plays, all_artist_sec, artist_name_by_id, 3)
        local top3 = {}
        for i = 1, #ids do
            local aid = ids[i]
            top3[i] = { aid = aid, name = artist_names[aid] or "", plays = all_artist_plays[aid] or 0 }
        end
        local res = {
            ver = plays_version, day = today_serial,
            total_sec = meta.all_sec, total_plays = meta.all_plays,
            song_count = all_song_count, album_count = all_album_count, artist_count = all_artist_count,
            top3 = top3,
        }
        if catalog_ready then summary_cache[period] = res end
        return res
    end

    local total_sec, total_plays = 0, 0
    local song_count, album_count, artist_count = 0, 0, 0
    local seen_song, seen_alb, art_plays, art_sec = {}, {}, {}, {}

    local partial = for_each_period_slice(period, load_budget_sec or C.SWITCH_LOAD_BUDGET_SEC, function(tid, p, sc)
        total_sec = total_sec + sc
        total_plays = total_plays + p
        if p > 0 and tr_path[tid] then
            if not seen_song[tid] then seen_song[tid] = true; song_count = song_count + 1 end
            local aid = get_aid(tid)
            if aid > 0 then
                if not art_plays[aid] then artist_count = artist_count + 1; art_plays[aid] = p
                else art_plays[aid] = art_plays[aid] + p end
                if sc > 0 then art_sec[aid] = (art_sec[aid] or 0) + sc end
            end
            local albid = get_albid(tid)
            if albid > 0 and not seen_alb[albid] then seen_alb[albid] = true; album_count = album_count + 1 end
        end
    end)

    local ids = top_k_ids(art_plays, art_sec, artist_name_by_id, 3)
    local top3 = {}
    for i = 1, #ids do
        local aid = ids[i]
        top3[i] = { aid = aid, name = artist_names[aid] or "", plays = art_plays[aid] or 0 }
    end
    local res = {
        ver = plays_version, day = today_serial,
        total_sec = total_sec, total_plays = total_plays,
        song_count = song_count, album_count = album_count, artist_count = artist_count,
        top3 = top3,
    }
    if catalog_ready and not partial then summary_cache[period] = res end
    return res
end

local function build_top_artists(period)
    load_all_catalog_sync()
    local ap, as
    if period == "all" then
        ap, as = all_artist_plays, all_artist_sec
    else
        ap, as = {}, {}
        for_each_period_slice(period, nil, function(tid, p, sc)
            if p > 0 and tr_path[tid] then
                local aid = get_aid(tid)
                if aid > 0 then
                    ap[aid] = (ap[aid] or 0) + p
                    as[aid] = (as[aid] or 0) + sc
                end
            end
        end)
    end
    local ids = top_k_ids(ap, as, artist_name_by_id, C.MAX_LIST_ROWS)
    local out = {}
    for i = 1, #ids do
        local aid = ids[i]
        out[i] = { aid = aid, name = artist_names[aid] or "", plays = ap[aid] or 0 }
    end
    return out
end

local function build_top_albums(period)
    load_all_catalog_sync()
    local alp, als, top_tid, top_p = {}, {}, {}, {}
    local function acc_track(tid, p, sc)
        local albid = p > 0 and tr_path[tid] and get_albid(tid) or 0
        if albid > 0 then
            alp[albid] = (alp[albid] or 0) + p
            als[albid] = (als[albid] or 0) + sc
            local cur_t = top_tid[albid]
            if not cur_t or p > top_p[albid] or (get_lib(cur_t) <= 0 and get_lib(tid) > 0) then
                top_tid[albid], top_p[albid] = tid, p
            end
        end
    end
    if period == "all" then
        for tid, ps in pairs(all_ps) do acc_track(tid, ps >> 38, ps & 0x3FFFFFFFFF) end
    else
        for_each_period_slice(period, nil, acc_track)
    end
    local ids = top_k_ids(alp, als, album_sort_key, C.MAX_LIST_ROWS)
    local out = {}
    for i = 1, #ids do
        local albid = ids[i]
        out[i] = {
            albid = albid,
            name = album_names[albid] or "",
            album_artist = album_artists[albid] or "",
            plays = alp[albid] or 0,
            top_tid = top_tid[albid],
        }
    end
    return out
end

local function build_top_songs(period, filter_aid)
    load_all_catalog_sync()
    local ps_tbl
    if period == "all" then
        ps_tbl = all_ps
    else
        ps_tbl = {}
        for_each_period_slice(period, nil, function(tid, p, sc)
            if (p > 0 or sc > 0) and tr_path[tid] and (not filter_aid or get_aid(tid) == filter_aid) then
                local cur = ps_tbl[tid] or 0
                local np = (cur >> 38) + p
                local ns = (cur & 0x3FFFFFFFFF) + sc
                if np > 0x1FFFFFF then np = 0x1FFFFFF end
                if ns > 0x3FFFFFFFFF then ns = 0x3FFFFFFFFF end
                ps_tbl[tid] = (np << 38) | ns
            end
        end)
    end
    local filter_fn = filter_aid and function(tid) return tr_path[tid] and get_aid(tid) == filter_aid end
                      or function(tid) return tr_path[tid] ~= nil end
    local ids = top_k_ids(ps_tbl, false, song_sort_key, C.MAX_LIST_ROWS, filter_fn)
    local out = {}
    for i = 1, #ids do
        local tid = ids[i]
        out[i] = { tid = tid, plays = (ps_tbl[tid] or 0) >> 38 }
    end
    return out
end

local function find_artist_sample_tracks(aid, max_n)
    local best_tid, best_p, paths = nil, -1, {}
    for tid, pth in pairs(tr_path) do
        if get_aid(tid) == aid and is_local_path(pth) then
            local p = (all_ps[tid] or 0) >> 38
            if p > best_p then best_p, best_tid = p, tid end
            if #paths < max_n then paths[#paths + 1] = pth end
        end
    end
    return best_tid, paths
end

--------------------------------------------------------------------------------
-- Unified async artwork & avatar resolution (batched UI refresh, disk-cached)
--------------------------------------------------------------------------------
local ART = {
    cache_dir_ready = false,
    cover_cache = {}, album_cover_cache = {}, bmp_bin_cache = {},
    cover_waiters = {}, bmp_waiters = {},
    cover_queue = {}, cover_in_flight = 0,
    artist_avatar_cache = {}, artist_pending = {},
    thumb_queue = {}, thumb_in_flight = false, thumb_retry_wait = false,
    pending_ui_updates = 0, list_stack = {},
}

local function get_cache_dir() return (plugin.sd_root() or ".") .. "/.plugins/ListeningStats/cache" end

local function abs_icon_path(p)
    if not p or p == "" or p:sub(1, 1) == "/" then return p end
    if plugin.realpath then
        local ok, rp = pcall(plugin.realpath, p)
        if ok and type(rp) == "string" and rp:sub(1, 1) == "/" then return rp end
    end
    return p
end

local function ensure_cache_dir()
    if ART.cache_dir_ready then return end
    local sd = plugin.sd_root()
    if not sd or sd == "" then return end
    pcall(plugin.mkdir, sd .. "/.plugins")
    pcall(plugin.mkdir, sd .. "/.plugins/ListeningStats")
    pcall(plugin.mkdir, sd .. "/.plugins/ListeningStats/cache")
    ART.cache_dir_ready = true
end

local function track_album_cache_key(tid)
    local albid = get_albid(tid)
    if albid <= 0 or not is_local_path(tr_path[tid]) then return nil end
    return (album_artists[albid] or "") .. "\0" .. (album_names[albid] or "")
end

local function cover_bin_path(akey, fallback)
    return get_cache_dir() .. "/c_" .. hash16(akey or fallback) .. ".bin"
end

local function resolve_lib_id(tid)
    local path = tr_path[tid]
    if not is_local_path(path) then return 0 end
    local lid = get_lib(tid)
    if lid > 0 then return lid end
    if lid == -1 then return 0 end
    local aid, albid = get_aid(tid), get_albid(tid)
    local ok, md = pcall(plugin.get_track_metadata, path)
    if ok and type(md) == "table" and md.id and md.id > 0 then
        local aa_changed = false
        if md.album_artist and md.album_artist ~= "" and not tr_aa[tid] and md.album_artist ~= track_artist_name(tid) then
            tr_aa[tid] = md.album_artist
            if albid > 0 then albid = intern_album(album_names[albid], md.album_artist) end
            aa_changed = true
        end
        if md.id <= C.MAX_PACKED_LIB_ID or aa_changed then
            tr_ids[tid] = pack_ids(aid, albid, md.id)
            dirty_t_shards[tid % C.TRACK_SHARDS] = true
        end
        return md.id
    end
    local filters = {}
    local art = track_artist_name(tid)
    if art ~= "" then filters.artist = art end
    if albid > 0 and album_names[albid] ~= "" then filters.album = album_names[albid] end
    if next(filters) then
        local ok2, songs = pcall(plugin.library_get_songs, 0, 100, filters)
        if ok2 and type(songs) == "table" then
            for i = 1, #songs do
                if songs[i].path == path and songs[i].id and songs[i].id > 0 then
                    if songs[i].id <= C.MAX_PACKED_LIB_ID then
                        tr_ids[tid] = pack_ids(aid, albid, songs[i].id)
                        dirty_t_shards[tid % C.TRACK_SHARDS] = true
                    end
                    return songs[i].id
                end
            end
        end
    end
    tr_ids[tid] = pack_ids(aid, albid, -1)
    return 0
end

local flush_ui_batch, pump_cover_queue, pump_thumb_queue

local function queues_idle()
    return ART.cover_in_flight == 0 and #ART.cover_queue == 0 and not ART.thumb_in_flight and #ART.thumb_queue == 0
end

local function mark_icon_ready(did_resolve)
    if did_resolve then ART.pending_ui_updates = ART.pending_ui_updates + 1 end
    if ART.pending_ui_updates > 0 and (ART.pending_ui_updates >= C.ICON_BATCH_SIZE or queues_idle()) then
        flush_ui_batch()
    end
end

local function set_artist_avatar(name, val)
    ART.artist_avatar_cache[name] = val
    ART.artist_pending[name] = nil
end

local function resolve_cover(tid, val)
    ART.cover_cache[tid] = val
    local akey = track_album_cache_key(tid)
    if akey and val then ART.album_cover_cache[akey] = val end
    local waiters = ART.cover_waiters[tid]
    ART.cover_waiters[tid] = nil
    if waiters then
        for i = 1, #waiters do set_artist_avatar(waiters[i], val) end
    end
end

local function enqueue_cover_job(tid, artist_name)
    if not tr_path[tid] then
        if artist_name then set_artist_avatar(artist_name, false) end
        return
    end
    if ART.cover_cache[tid] ~= nil then
        if artist_name then
            set_artist_avatar(artist_name, ART.cover_cache[tid])
            mark_icon_ready(ART.cover_cache[tid] ~= false)
        end
        return
    end
    if ART.cover_waiters[tid] then
        if artist_name then table.insert(ART.cover_waiters[tid], artist_name) end
        return
    end
    local lib_id = resolve_lib_id(tid)
    if lib_id <= 0 then
        ART.cover_cache[tid] = false
        if artist_name then set_artist_avatar(artist_name, false) end
        return
    end
    ART.cover_waiters[tid] = artist_name and { artist_name } or {}
    ART.cover_queue[#ART.cover_queue + 1] = { tid = tid, lib_id = lib_id }
    pump_cover_queue()
end

-- LVGL's streaming BMP decoder cannot be scaled by pill_row_apply_icon(), so
-- convert library albumart .bmp files once into cached .bin thumbnails.
local function convert_bmp_cover(bmp_path, tid)
    local cached = ART.bmp_bin_cache[bmp_path]
    if cached ~= nil then
        resolve_cover(tid, cached)
        mark_icon_ready(cached ~= false)
        return
    end
    local dest = cover_bin_path(track_album_cache_key(tid), bmp_path)
    if file_exists(dest) then
        local resolved = abs_icon_path(dest)
        ART.bmp_bin_cache[bmp_path] = resolved
        resolve_cover(tid, resolved)
        mark_icon_ready(true)
        return
    end
    local w = ART.bmp_waiters[bmp_path]
    if w then w[#w + 1] = tid; return end
    ART.bmp_waiters[bmp_path] = { tid }
    ART.thumb_queue[#ART.thumb_queue + 1] = { kind = "cover", key = bmp_path, src = bmp_path, dest = dest, retries = 0 }
    pump_thumb_queue()
end

local function finish_thumb_job(job, resolved)
    if job.kind == "cover" then
        ART.bmp_bin_cache[job.key] = resolved
        local tids = ART.bmp_waiters[job.key]
        ART.bmp_waiters[job.key] = nil
        if tids then
            for i = 1, #tids do resolve_cover(tids[i], resolved) end
        end
        mark_icon_ready(resolved ~= false)
    elseif resolved then
        set_artist_avatar(job.key, resolved)
        mark_icon_ready(true)
    elseif job.fallback_tid then
        enqueue_cover_job(job.fallback_tid, job.key)
    else
        set_artist_avatar(job.key, false)
        mark_icon_ready(false)
    end
end

pump_cover_queue = function()
    while ART.cover_in_flight < C.MAX_COVER_IN_FLIGHT and #ART.cover_queue > 0 do
        local job = table.remove(ART.cover_queue, 1)
        ART.cover_in_flight = ART.cover_in_flight + 1
        local ok, queued, err = pcall(plugin.library_album_cover_async, job.lib_id, 72, function(bmp_path, cb_err)
            ART.cover_in_flight = math.max(0, ART.cover_in_flight - 1)
            if bmp_path and bmp_path ~= "" and not cb_err then
                local abs_p = abs_icon_path(bmp_path)
                if abs_p:lower():sub(-4) == ".bmp" then
                    convert_bmp_cover(abs_p, job.tid)
                else
                    resolve_cover(job.tid, abs_p)
                    mark_icon_ready(true)
                end
            else
                resolve_cover(job.tid, false)
                mark_icon_ready(false)
            end
            pump_cover_queue()
        end)
        if not ok or not queued then
            ART.cover_in_flight = math.max(0, ART.cover_in_flight - 1)
            if err == "busy" then table.insert(ART.cover_queue, 1, job); return end
            resolve_cover(job.tid, false)
        end
    end
end

pump_thumb_queue = function()
    if ART.thumb_in_flight or #ART.thumb_queue == 0 then return end
    ensure_cache_dir()
    local job = ART.thumb_queue[1]
    ART.thumb_in_flight, ART.thumb_retry_wait = true, false
    local function handle_result(out_path, err)
        ART.thumb_in_flight = false
        if err == "busy" and (job.retries or 0) < 3 then
            job.retries = (job.retries or 0) + 1
            ART.thumb_retry_wait = true
            return
        end
        table.remove(ART.thumb_queue, 1)
        local resolved = (out_path and out_path ~= "" and not err) and abs_icon_path(out_path) or false
        finish_thumb_job(job, resolved)
        pump_thumb_queue()
    end
    local ok, started, err = pcall(plugin.image_thumbnail_async, job.src, job.dest, 80, 80, handle_result)
    if not ok or not started then handle_result(nil, ok and err or "error") end
end

local function find_artist_image_file(paths)
    local sd_root = plugin.sd_root() or ""
    local checked = {}
    local names = { "artist.jpg", "artist.png", "Artist.jpg", "Artist.png" }
    local function probe(dir)
        if not dir or dir == "" or checked[dir] or (sd_root ~= "" and #dir < #sd_root) then return nil end
        checked[dir] = true
        for i = 1, #names do
            local p = dir .. "/" .. names[i]
            if file_exists(p) then return p end
        end
    end
    for i = 1, #paths do
        local dir = path_dir(paths[i])
        local hit = probe(dir)
        if hit then return hit end
        local parent = path_dir(dir)
        if parent and parent ~= sd_root then
            hit = probe(parent)
            if hit then return hit end
        end
    end
end

local function cached_album_bin(tid)
    local akey = track_album_cache_key(tid)
    if not akey then return nil end
    if ART.album_cover_cache[akey] ~= nil then return ART.album_cover_cache[akey] end
    local dest = cover_bin_path(akey, nil)
    if file_exists(dest) then
        local r = abs_icon_path(dest)
        ART.album_cover_cache[akey] = r
        return r
    end
    return nil
end

local function request_artist_avatar(ent)
    local name = ent.name or ""
    if ART.artist_avatar_cache[name] ~= nil then return ART.artist_avatar_cache[name] or C.ICON_FALLBACK_ARTIST end
    if ART.artist_pending[name] then return C.ICON_FALLBACK_ARTIST end
    local dest = get_cache_dir() .. "/a_" .. hash16(name) .. ".bin"
    if file_exists(dest) then
        local r = abs_icon_path(dest)
        ART.artist_avatar_cache[name] = r
        return r
    end
    ART.artist_pending[name] = true
    local fallback_tid, paths = find_artist_sample_tracks(ent.aid, 5)
    local src = find_artist_image_file(paths)
    if src then
        ART.thumb_queue[#ART.thumb_queue + 1] = { kind = "artist", key = name, src = src, dest = dest, fallback_tid = fallback_tid, retries = 0 }
        pump_thumb_queue()
        return C.ICON_FALLBACK_ARTIST
    end
    if fallback_tid then
        local hit = cached_album_bin(fallback_tid)
        if hit then
            ART.cover_cache[fallback_tid] = hit
            set_artist_avatar(name, hit)
            return hit
        end
        if ART.cover_cache[fallback_tid] ~= nil then
            set_artist_avatar(name, ART.cover_cache[fallback_tid])
            return ART.cover_cache[fallback_tid] or C.ICON_FALLBACK_ARTIST
        end
        enqueue_cover_job(fallback_tid, name)
        return C.ICON_FALLBACK_ARTIST
    end
    set_artist_avatar(name, false)
    return C.ICON_FALLBACK_ARTIST
end

local function request_song_cover(tid)
    if not tid then return C.ICON_FALLBACK_ALBUM end
    if ART.cover_cache[tid] ~= nil then return ART.cover_cache[tid] or C.ICON_FALLBACK_ALBUM end
    local hit = cached_album_bin(tid)
    if hit ~= nil then
        ART.cover_cache[tid] = hit
        return hit or C.ICON_FALLBACK_ALBUM
    end
    enqueue_cover_job(tid, nil)
    return C.ICON_FALLBACK_ALBUM
end

--------------------------------------------------------------------------------
-- UI screens
--------------------------------------------------------------------------------
local open_artist_songs

local function build_list_rows(st)
    local rows = {}
    if st.kind == "artists" then
        for i = 1, #st.items do
            local ent = st.items[i]
            rows[i] = { label = display_artist(ent.name) .. "\n" .. fmt_plays(ent.plays), icon = request_artist_avatar(ent), wrap = true }
        end
    elseif st.kind == "albums" then
        for i = 1, #st.items do
            local ent = st.items[i]
            rows[i] = { label = display_album(ent.name) .. "\n" .. display_artist(ent.album_artist) .. " · " .. fmt_plays(ent.plays), icon = request_song_cover(ent.top_tid), wrap = true }
        end
    else
        for i = 1, #st.items do
            local ent = st.items[i]
            local pth = tr_path[ent.tid] or ""
            local title = (tr_title[ent.tid] and tr_title[ent.tid] ~= "") and tr_title[ent.tid] or (pth:match("([^/]+)$") or pth)
            rows[i] = { label = title .. "\n" .. display_artist(track_artist_name(ent.tid)) .. " · " .. fmt_plays(ent.plays), icon = request_song_cover(ent.tid), wrap = true }
        end
    end
    return rows
end

flush_ui_batch = function()
    ART.pending_ui_updates = 0
    for i = #ART.list_stack, 1, -1 do
        local st = ART.list_stack[i]
        if st.handle and plugin.is_list_showing(st.handle) then
            local new_h = plugin.show_list(st.title, build_list_rows(st), st.on_select, { replace = st.handle })
            if new_h then st.handle = new_h end
            return
        end
    end
    if main_handle and plugin.is_settings_showing(main_handle) then render_main(true) end
end

local function show_ranked_list(kind, title, entries, on_pick)
    local st = {
        kind = kind, title = title, items = entries,
        on_select = function(idx) if entries[idx] then on_pick(entries[idx]) end end,
    }
    st.handle = plugin.show_list(title, build_list_rows(st), st.on_select)
    if st.handle then
        ART.list_stack[#ART.list_stack + 1] = st
        while #ART.list_stack > 4 do table.remove(ART.list_stack, 1) end
    end
end

local function play_song_entry(ent)
    local pth = tr_path[ent.tid]
    if is_local_path(pth) and file_exists(pth) then plugin.play_file(pth)
    else plugin.show_toast(tr("Track not available"), 2500) end
end

local function play_album_entry(ent)
    local tracks
    if ent.album_artist ~= "" and ent.name ~= "" then
        local ok, res = pcall(plugin.get_album_tracks, ent.album_artist, ent.name)
        if ok and type(res) == "table" and #res > 0 then tracks = res end
    end
    if not tracks and ent.name ~= "" then
        local f = { album = ent.name }
        if ent.album_artist ~= "" then f.album_artist = ent.album_artist end
        local ok, songs = pcall(plugin.library_get_songs, 0, 200, f)
        if ok and type(songs) == "table" and #songs > 0 then
            tracks = {}
            for i = 1, #songs do if songs[i].path and songs[i].path ~= "" then tracks[#tracks + 1] = songs[i].path end end
        end
    end
    if not tracks or #tracks == 0 then
        local played = {}
        for tid, pth in pairs(tr_path) do
            if get_albid(tid) == ent.albid and is_local_path(pth) and file_exists(pth) then
                played[#played + 1] = tid
            end
        end
        table.sort(played, function(a, b) return ((all_ps[a] or 0) >> 38) > ((all_ps[b] or 0) >> 38) end)
        tracks = {}
        for i = 1, #played do tracks[i] = tr_path[played[i]] end
    end
    if #tracks > 0 then plugin.play_list(tracks, 1)
    else plugin.show_toast(tr("Track not available"), 2500) end
end

open_artist_songs = function(ent) show_ranked_list("songs", display_artist(ent.name), build_top_songs(meta.period, ent.aid), play_song_entry) end
local function open_all_artists() show_ranked_list("artists", tr("All artists"), build_top_artists(meta.period), open_artist_songs) end
local function open_top_albums() show_ranked_list("albums", tr("Top albums"), build_top_albums(meta.period), play_album_entry) end
local function open_top_songs() show_ranked_list("songs", tr("Top songs"), build_top_songs(meta.period, nil), play_song_entry) end

local function do_reset()
    local keys = plugin.storage.list("")
    if type(keys) == "table" then
        for i = 1, #keys do plugin.storage.delete(keys[i]) end
    end
    meta.next_id, meta.all_sec, meta.all_plays, meta.months = 1, 0, 0, {}
    artist_to_id, artist_names, next_artist_id = {}, {}, 0
    album_to_id, album_names, album_artists, next_album_id = {}, {}, {}, 0
    tr_path, tr_title, tr_ids, tr_aa, tr_rkey = {}, {}, {}, {}, {}
    id_by_path, id_by_rkey, all_ps = {}, {}, {}
    all_song_count, all_artist_count, all_album_count = 0, 0, 0
    all_artist_plays, all_artist_sec, all_album_plays = {}, {}, {}
    month_cache, pending_deltas = {}, {}
    dirty_t_shards, dirty_a_shards, dirty_months, dirty_meta = {}, {}, {}, false
    catalog_ready, bg_loader.phase, bg_loader.tid_limit_logged = true, "done", false
    invalidate_summaries()
    ART.cover_cache, ART.album_cover_cache, ART.bmp_bin_cache, ART.cover_waiters, ART.bmp_waiters = {}, {}, {}, {}, {}
    ART.cover_queue, ART.artist_avatar_cache, ART.artist_pending, ART.thumb_queue = {}, {}, {}, {}
    if session then
        local title, artist, album, dur, primary = plugin.get_now_playing()
        if title or (plugin.get_current_track_path() or "") ~= "" then
            start_session(title, artist, album, dur, "", "", primary, true)
        else
            session = nil
        end
    end
    plugin.show_toast(tr("Statistics cleared"), 2000)
    render_main(true)
end

local function confirm_reset() plugin.show_confirmation(tr("Reset listening statistics?"), tr("Reset"), do_reset) end

local function set_period(p)
    if meta.period == p then return end
    meta.period = p
    dirty_meta = true
    save_meta_now()
    render_main(true)
end

local PERIODS = { "week", "month", "year", "all" }
local PERIOD_LABELS = { week = "Week", month = "Month", year = "Year", all = "All time" }

render_main = function(update)
    local summary = compute_period_summary(meta.period, update and C.SWITCH_LOAD_BUDGET_SEC or C.OPEN_LOAD_BUDGET_SEC)
    last_caption_refresh_wall, live_sec_unrendered = os.time(), 0
    local rows = {}
    if summary.total_plays == 0 then
        rows[#rows + 1] = { type = "text", label = tr("No plays in this period yet."), wrap = true }
    else
        for i = 1, #summary.top3 do
            local ent = summary.top3[i]
            rows[#rows + 1] = {
                type = "row", icon = request_artist_avatar(ent),
                label = display_artist(ent.name) .. " · " .. fmt_plays(ent.plays), wrap = true,
                on_select = function() open_artist_songs(ent) end,
            }
        end
        rows[#rows + 1] = { type = "row", label = tr("All artists"), on_select = open_all_artists }
        rows[#rows + 1] = { type = "row", label = tr("Top albums"), on_select = open_top_albums }
        rows[#rows + 1] = { type = "row", label = tr("Top songs"), on_select = open_top_songs }
    end
    rows[#rows + 1] = { type = "row", label = tr("Reset statistics"), on_select = confirm_reset }

    local opts = {
        update = update == true, layout = "status",
        caption = fmt_caption(summary.total_sec, summary.total_plays),
        gauges = {
            { image = C.ICON_GAUGE_SONGS, ring = false, label = fmt_songs(summary.song_count) },
            { image = C.ICON_GAUGE_ALBUMS, ring = false, label = fmt_albums(summary.album_count) },
            { image = C.ICON_GAUGE_ARTISTS, ring = false, label = fmt_artists(summary.artist_count) },
        },
        tabs_title = tr("Period"), tabs = {},
    }
    for i, p in ipairs(PERIODS) do
        opts.tabs[i] = { label = tr(PERIOD_LABELS[p]), selected = meta.period == p, on_select = function() set_period(p) end }
    end
    local h = plugin.show_settings_list(tr("Listening stats"), rows, opts)
    if h then main_handle = h end
end

local function on_background_tick()
    if session then sample_session(true, false) end
    local now = os.time()

    if not catalog_ready then
        bg_load_step()
        if catalog_ready and main_handle and plugin.is_settings_showing(main_handle) then render_main(true) end
    elseif bg_loader.phase ~= "done" then
        local did = bg_load_step()
        if did and bg_loader.phase == "done" and main_handle and plugin.is_settings_showing(main_handle) then render_main(true) end
    elseif (now - last_flush_wall) >= C.FLUSH_INTERVAL then
        flush_storage(false)
    end

    if live_sec_unrendered > 0 and (now - last_caption_refresh_wall) >= C.CAPTION_REFRESH_INTERVAL then
        if main_handle and plugin.is_settings_showing(main_handle) then render_main(true) end
    end
    if ART.thumb_retry_wait and not ART.thumb_in_flight and #ART.thumb_queue > 0 then pump_thumb_queue() end
    if #ART.cover_queue > 0 and ART.cover_in_flight < C.MAX_COVER_IN_FLIGHT then pump_cover_queue() end
    if ART.pending_ui_updates > 0 then flush_ui_batch() end
end

local function ensure_timer()
    if timer_handle ~= nil then return end
    local ok, h = pcall(plugin.set_interval, C.SAMPLE_INTERVAL, on_background_tick)
    if ok and h then timer_handle = h end
end

local function open_main()
    ensure_timer()
    if session then sample_session(true, false) end
    ART.list_stack = {}
    render_main(false)
end

--------------------------------------------------------------------------------
-- Lifecycle hooks & startup
--------------------------------------------------------------------------------
load_meta()

plugin.on("track_started", function(title, artist, album, duration, provider, track_id, primary_artist)
    if session then sample_session(true, true); flush_storage(true) end
    start_session(title, artist, album, duration, provider, track_id, primary_artist, false)
end)

plugin.on("paused", function()
    if session then sample_session(true, true); session.active = false; flush_storage(true) end
end)

plugin.on("resumed", function()
    if session then
        session.last_wall = os.time()
        session.last_pos = tonumber(plugin.get_position()) or session.last_pos
        session.active = true
    end
end)

plugin.on("stopped", function()
    if session then sample_session(true, true); session = nil; flush_storage(true) end
end)

plugin.on("suspending", function()
    if session then sample_session(true, true); session.active = false end
    flush_storage(true)
end)

plugin.on("system_resumed", function()
    if session then
        session.last_wall = os.time()
        session.last_pos = tonumber(plugin.get_position()) or session.last_pos
        session.active = (plugin.is_playing() == true) and (plugin.is_paused() ~= true)
    end
end)

do
    local title, artist, album, duration, primary_artist = plugin.get_now_playing()
    local path = plugin.get_current_track_path()
    if (title and title ~= "") or (path and path ~= "") then
        start_session(title, artist, album, duration, "", "", primary_artist, true)
    end
end

ensure_timer()
plugin.register_list_item("music", tr("Listening stats"), open_main, { icon = C.ICON_MENU })
