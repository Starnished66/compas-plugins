-- Listening Stats plugin for Compás
-- Tracks listening time and play counts with pure Lua and plugin.storage.

plugin.define({
    id = "org.compasmusic.listening_stats",
    name = "Listening Stats",
    version = "1.1.0",
    api_min = 21,
})

local C = {
    ICON_MENU = "ListeningStats/icon.png",
    ICON_GAUGE_SONGS = "ListeningStats/images/songs.png",
    ICON_GAUGE_ALBUMS = "ListeningStats/images/albums.png",
    ICON_GAUGE_ARTISTS = "ListeningStats/images/artists.png",
    ICON_FALLBACK_ARTIST = "ListeningStats/images/artist.png",
    ICON_FALLBACK_ALBUM = "ListeningStats/images/album.png",
    SAMPLE_INTERVAL = 5,
    RETRY_INTERVAL = 60,
    SAMPLE_CAP = 6,
    MIN_TRACK_CATALOG_SEC = 10,
    CAPTION_REFRESH_INTERVAL = 60,
    MAX_LIST_ROWS = 100,
    MAX_COVER_IN_FLIGHT = 16,
    ICON_BATCH_SIZE = 4,
    FIRST_ROWS = 7,
    MAX_PACKED_LIB_ID = 0x3FFFFE, -- 4,194,302 (lib_id + 1 fits in 22 bits)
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
        ["Could not save statistics"] = "Statistik konnte nicht gespeichert werden",
        ["Statistics cleared"] = "Statistik zurückgesetzt", ["Track not available"] = "Titel nicht verfügbar",
        ["Unknown artist"] = "Unbekannter Interpret", ["Unknown album"] = "Unbekanntes Album",
        ["%s listened · %s"] = "%s · %s", ["%d min"] = "%d min", ["%d h"] = "%d h",
        ["%d h %d min"] = "%d h %d min", ["%d d"] = "%d d", ["%d d %d h"] = "%d d %d h",
        ["%d song"] = "%d Titel", ["%d songs"] = "%d Titel",
        ["%d album"] = "%d Album", ["%d albums"] = "%d Alben", ["%d%% of album"] = "%d%% des Albums",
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
        ["Could not save statistics"] = "No se pudieron guardar las estadísticas",
        ["Statistics cleared"] = "Estadísticas restablecidas", ["Track not available"] = "Pista no disponible",
        ["Unknown artist"] = "Artista desconocido", ["Unknown album"] = "Álbum desconocido",
        ["%s listened · %s"] = "%s escuchados · %s", ["%d min"] = "%d min", ["%d h"] = "%d h",
        ["%d h %d min"] = "%d h %d min", ["%d d"] = "%d d", ["%d d %d h"] = "%d d %d h",
        ["%d song"] = "%d canción", ["%d songs"] = "%d canciones",
        ["%d album"] = "%d álbum", ["%d albums"] = "%d álbumes", ["%d%% of album"] = "%d%% del álbum",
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
        ["Could not save statistics"] = "Tilastojen tallennus epäonnistui",
        ["Statistics cleared"] = "Tilastot palautettu", ["Track not available"] = "Kappale ei ole saatavilla",
        ["Unknown artist"] = "Tuntematon esittäjä", ["Unknown album"] = "Tuntematon albumi",
        ["%s listened · %s"] = "%s kuunneltu · %s", ["%d min"] = "%d min", ["%d h"] = "%d h",
        ["%d h %d min"] = "%d h %d min", ["%d d"] = "%d pv", ["%d d %d h"] = "%d pv %d h",
        ["%d song"] = "%d kappale", ["%d songs"] = "%d kappaletta",
        ["%d album"] = "%d albumi", ["%d albums"] = "%d albumia", ["%d%% of album"] = "%d%% albumista",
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
        ["Could not save statistics"] = "Impossible d’enregistrer les statistiques",
        ["Statistics cleared"] = "Statistiques réinitialisées", ["Track not available"] = "Morceau indisponible",
        ["Unknown artist"] = "Artiste inconnu", ["Unknown album"] = "Album inconnu",
        ["%s listened · %s"] = "%s d'écoute · %s", ["%d min"] = "%d min", ["%d h"] = "%d h",
        ["%d h %d min"] = "%d h %d min", ["%d d"] = "%d j", ["%d d %d h"] = "%d j %d h",
        ["%d song"] = "%d morceau", ["%d songs"] = "%d morceaux",
        ["%d album"] = "%d album", ["%d albums"] = "%d albums", ["%d%% of album"] = "%d%% de l'album",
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
        ["Could not save statistics"] = "Impossibile salvare le statistiche",
        ["Statistics cleared"] = "Statistiche ripristinate", ["Track not available"] = "Brano non disponibile",
        ["Unknown artist"] = "Artista sconosciuto", ["Unknown album"] = "Album sconosciuto",
        ["%s listened · %s"] = "%s di ascolto · %s", ["%d min"] = "%d min", ["%d h"] = "%d h",
        ["%d h %d min"] = "%d h %d min", ["%d d"] = "%d g", ["%d d %d h"] = "%d g %d h",
        ["%d song"] = "%d brano", ["%d songs"] = "%d brani",
        ["%d album"] = "%d album", ["%d albums"] = "%d album", ["%d%% of album"] = "%d%% dell'album",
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
        ["Could not save statistics"] = "統計を保存できませんでした",
        ["Statistics cleared"] = "統計をリセットしました", ["Track not available"] = "曲を再生できません",
        ["Unknown artist"] = "不明なアーティスト", ["Unknown album"] = "不明なアルバム",
        ["%s listened · %s"] = "%s 再生 · %s", ["%d min"] = "%d分", ["%d h"] = "%d時間",
        ["%d h %d min"] = "%d時間%d分", ["%d d"] = "%d日", ["%d d %d h"] = "%d日%d時間",
        ["%d song"] = "%d曲", ["%d songs"] = "%d曲",
        ["%d album"] = "%dアルバム", ["%d albums"] = "%dアルバム", ["%d%% of album"] = "アルバムの%d%%",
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
        ["Could not save statistics"] = "통계를 저장할 수 없습니다",
        ["Statistics cleared"] = "통계를 초기화했습니다", ["Track not available"] = "곡을 재생할 수 없습니다",
        ["Unknown artist"] = "알 수 없는 아티스트", ["Unknown album"] = "알 수 없는 앨범",
        ["%s listened · %s"] = "%s 청취 · %s", ["%d min"] = "%d분", ["%d h"] = "%d시간",
        ["%d h %d min"] = "%d시간 %d분", ["%d d"] = "%d일", ["%d d %d h"] = "%d일 %d시간",
        ["%d song"] = "%d곡", ["%d songs"] = "%d곡",
        ["%d album"] = "앨범 %d개", ["%d albums"] = "앨범 %d개", ["%d%% of album"] = "앨범의 %d%%",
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
        ["Could not save statistics"] = "Statistieken opslaan mislukt",
        ["Statistics cleared"] = "Statistieken hersteld", ["Track not available"] = "Nummer niet beschikbaar",
        ["Unknown artist"] = "Onbekende artiest", ["Unknown album"] = "Onbekend album",
        ["%s listened · %s"] = "%s geluisterd · %s", ["%d min"] = "%d min", ["%d h"] = "%d uur",
        ["%d h %d min"] = "%d uur %d min", ["%d d"] = "%d d", ["%d d %d h"] = "%d d %d uur",
        ["%d song"] = "%d nummer", ["%d songs"] = "%d nummers",
        ["%d album"] = "%d album", ["%d albums"] = "%d albums", ["%d%% of album"] = "%d%% van album",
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
        ["Could not save statistics"] = "Não foi possível salvar as estatísticas",
        ["Statistics cleared"] = "Estatísticas redefinidas", ["Track not available"] = "Faixa indisponível",
        ["Unknown artist"] = "Artista desconhecido", ["Unknown album"] = "Álbum desconhecido",
        ["%s listened · %s"] = "%s ouvidos · %s", ["%d min"] = "%d min", ["%d h"] = "%d h",
        ["%d h %d min"] = "%d h %d min", ["%d d"] = "%d d", ["%d d %d h"] = "%d d %d h",
        ["%d song"] = "%d música", ["%d songs"] = "%d músicas",
        ["%d album"] = "%d álbum", ["%d albums"] = "%d álbuns", ["%d%% of album"] = "%d%% do álbum",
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
        ["Could not save statistics"] = "Не удалось сохранить статистику",
        ["Statistics cleared"] = "Статистика сброшена", ["Track not available"] = "Трек недоступен",
        ["Unknown artist"] = "Неизвестный исполнитель", ["Unknown album"] = "Неизвестный альбом",
        ["%s listened · %s"] = "%s · %s", ["%d min"] = "%d мин", ["%d h"] = "%d ч",
        ["%d h %d min"] = "%d ч %d мин", ["%d d"] = "%d д", ["%d d %d h"] = "%d д %d ч",
        ["%d song"] = "%d песня", ["%d songs (few)"] = "%d песни", ["%d songs"] = "%d песен",
        ["%d album"] = "%d альбом", ["%d albums (few)"] = "%d альбома", ["%d albums"] = "%d альбомов", ["%d%% of album"] = "%d%% альбома",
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
        ["Could not save statistics"] = "Не вдалося зберегти статистику",
        ["Statistics cleared"] = "Статистику скинуто", ["Track not available"] = "Композиція недоступна",
        ["Unknown artist"] = "Невідомий виконавець", ["Unknown album"] = "Невідомий альбом",
        ["%s listened · %s"] = "%s · %s", ["%d min"] = "%d хв", ["%d h"] = "%d год",
        ["%d h %d min"] = "%d год %d хв", ["%d d"] = "%d д", ["%d d %d h"] = "%d д %d год",
        ["%d song"] = "%d композиція", ["%d songs (few)"] = "%d композиції", ["%d songs"] = "%d композицій",
        ["%d album"] = "%d альбом", ["%d albums (few)"] = "%d альбоми", ["%d albums"] = "%d альбомів", ["%d%% of album"] = "%d%% альбому",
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
        ["Could not save statistics"] = "Không thể lưu thống kê",
        ["Statistics cleared"] = "Đã đặt lại thống kê", ["Track not available"] = "Bài hát không khả dụng",
        ["Unknown artist"] = "Nghệ sĩ không xác định", ["Unknown album"] = "Album không xác định",
        ["%s listened · %s"] = "Nghe %s · %s", ["%d min"] = "%d phút", ["%d h"] = "%d giờ",
        ["%d h %d min"] = "%d giờ %d phút", ["%d d"] = "%d ngày", ["%d d %d h"] = "%d ngày %d giờ",
        ["%d song"] = "%d bài hát", ["%d songs"] = "%d bài hát",
        ["%d album"] = "%d album", ["%d albums"] = "%d album", ["%d%% of album"] = "%d%% album",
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
        ["Could not save statistics"] = "无法保存统计数据",
        ["Statistics cleared"] = "统计已重置", ["Track not available"] = "歌曲不可用",
        ["Unknown artist"] = "未知艺术家", ["Unknown album"] = "未知专辑",
        ["%s listened · %s"] = "已听 %s · %s", ["%d min"] = "%d 分钟", ["%d h"] = "%d 小时",
        ["%d h %d min"] = "%d 小时 %d 分", ["%d d"] = "%d 天", ["%d d %d h"] = "%d 天 %d 小时",
        ["%d song"] = "%d 首歌曲", ["%d songs"] = "%d 首歌曲",
        ["%d album"] = "%d 张专辑", ["%d albums"] = "%d 张专辑", ["%d%% of album"] = "专辑的 %d%%",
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
-- Track catalog and all-time totals
--------------------------------------------------------------------------------
local VALID_PERIODS = { week = true, month = true, year = true, all = true }
local meta = { period = "all", next_id = 1, all_sec = 0, all_plays = 0 }

-- Store names in small string buckets. IDs point straight to their offsets.
local function catalog()
    local buckets, offsets = {}, {}
    local function find(name)
        local h = 0
        for i = 1, #name do h = (h * 16777619 + name:byte(i)) & 4095 end
        local data, pos = buckets[h] or "", 1
        while pos <= #data do
            local id, value
            id, value, pos = string.unpack("I4s4", data, pos)
            if value == name then return id end
        end
        return nil, h, data
    end
    local function intern(name, id)
        local old, h, data = find(name)
        if old then return old end
        id = id or #offsets + 1
        offsets[id] = (#data + 5) << 12 | h
        buckets[h] = data .. string.pack("I4s4", id, name)
        return id
    end
    local function read(_, id)
        local at = offsets[id]
        if at then return (string.unpack("s4", buckets[at & 4095], at >> 12)) end
    end
    return setmetatable({}, {__index = read}), intern, find
end

local artist_names, intern_artist = catalog()
local albums, intern_album = catalog()
local function album_name(id) return (albums[id] or ""):match("%z(.*)$") or "" end
local function album_artist(id) return (albums[id] or ""):match("^(.-)%z") or "" end

-- Dense packed arrays (zero per-track tables; 64-bit Lua 5.5 integers)
local tr_path, intern_path, id_by_path = catalog()
local tr_title, tr_ids = {}, {} -- tr_ids[tid] = (aid<<42)|(albid<<22)|(lib_id+1)
local tr_aa, tr_rkey = {}, {}                -- sparse: only set when album_artist differs or remote
local id_by_rkey = {}

local all_ps = {}                            -- all_ps[tid] = (plays<<38)|sec
local all_song_count, all_artist_count, all_album_count = 0, 0, 0
local all_artist_plays, all_artist_sec, played_albums = {}, {}, {}

local function pack_ids(aid, albid, lib_id)
    local lib = (lib_id or 0) + 1
    if lib < 0 then
        lib = 0 -- -1 (known not in library)
    elseif lib > 0x3FFFFF then
        lib = 1 -- 0 (unknown; look up in the library when needed)
    end
    return ((aid or 0) << 42) | ((albid or 0) << 22) | lib
end
local function get_aid(tid) return (tr_ids[tid] or 0) >> 42 end
local function get_albid(tid) return ((tr_ids[tid] or 0) >> 22) & 0xFFFFF end
local function get_lib(tid) return ((tr_ids[tid] or 0) & 0x3FFFFF) - 1 end

local plays_version = 0
local last_caption_refresh_wall = os.time()
local live_sec_unrendered = 0

local catalog_ready = false
local artist_index = {}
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
    if lpath then return (id_by_path(lpath)) end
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
    if albid > 0 and add_p > 0 then
        local word, bit = albid >> 6, 1 << (albid & 63)
        local seen = played_albums[word] or 0
        if seen & bit == 0 then
            played_albums[word] = seen | bit
            all_album_count = all_album_count + 1
        end
    end
end

local function register_track(tid, path, title, artist, album, album_artist, lib_id, rkey)
    local aid = intern_artist(artist)
    local aa = (album_artist and album_artist ~= "" and album_artist ~= artist) and album_artist or nil
    local eff_aa = aa or (artist or "")
    local albid = album and album ~= "" and intern_album(eff_aa .. "\0" .. album) or 0
    if rkey then tr_path[tid] = path or "" else intern_path(path, tid) end
    tr_title[tid] = title or ""
    tr_ids[tid] = pack_ids(aid, albid, lib_id or 0)
    tr_aa[tid] = aa
    tr_rkey[tid] = rkey
    if rkey then
        id_by_rkey[rkey] = tid
    elseif not is_local_path(path) then
        local uk = "u:" .. (path or "") .. "\t" .. (artist or "") .. "\t" .. (title or "")
        tr_rkey[tid] = uk
        id_by_rkey[uk] = tid
    end
    if tid >= meta.next_id then meta.next_id = tid + 1 end
end

local session
local days, loaded, merged, dirty = {}, {}, {}, {}
local refresh_due, warned, period_dirty, period_read
local deadline, merging, months, retry_range, reset
local keys, fold_retry, full_months = {}, {}, {}

local function remove_key(key)
    if not plugin.storage.delete(key) then return false end
    keys[key] = nil
    return true
end

local function checkpoint()
    if os.clock() >= deadline then coroutine.yield() end
end

local function warn_save()
    if not warned then
        warned = true
        plugin.show_toast(tr("Could not save statistics"), 3000)
    end
    return false
end

local function save(key, value)
    if plugin.storage.set(key, value) then
        if key ~= "period" then keys[key] = true end
        return true
    end
    if key ~= "period" then
        local existing, err = plugin.storage.get(key)
        if existing or err then keys[key] = true end
    end
    return warn_save()
end

local function update_period()
    if not period_read then
        local p, err = plugin.storage.get("period")
        if err then return end
        period_read = true
        if not period_dirty and VALID_PERIODS[p] then meta.period, refresh_due = p, true end
    end
    if period_dirty and os.time() >= period_dirty then
        if save("period", meta.period) then period_dirty = nil
        else period_dirty = os.time() + C.RETRY_INTERVAL end
    end
end

local function credit(tid, plays, sec)
    meta.all_sec = meta.all_sec + sec
    meta.all_plays = meta.all_plays + plays
    local first = not all_ps[tid]
    add_all_time_counters(tid, plays, sec)
    if (first or plays > 0) and is_local_path(tr_path[tid]) then
        local aid = get_aid(tid)
        local entry = artist_index[aid]
        if not entry then artist_index[aid] = tid; return end
        if type(entry) == "number" then
            if entry == tid then return end
            entry = { tr_path[entry], best = entry }
            artist_index[aid] = entry
        end
        if first and #entry < 5 then entry[#entry + 1] = tr_path[tid] end
        if not entry.best or (all_ps[tid] >> 38) > (all_ps[entry.best] >> 38) then entry.best = tid end
    end
end

-- Day and month rows use the same packed counters as all_ps in memory.
local function encode(rows, mask, order)
    local lines = mask and { "days=" .. mask } or {}
    for tid, ps in pairs(rows) do
        lines[#lines + 1] = table.concat({
            ps >> 38, ps & 0x3FFFFFFFFF, esc(tr_path[tid]), esc(tr_title[tid]),
            esc(track_artist_name(tid)), esc(album_name(get_albid(tid))),
            esc(tr_aa[tid]), get_lib(tid), esc(tr_rkey[tid]),
        }, "\t")
        if order then order[#order + 1] = tid end
        if mask then checkpoint() end
    end
    return table.concat(lines, "\n")
end

local function decode(raw, rows, count)
    for line in raw:gmatch("[^\n]+") do
        local p, s, path, title, artist, album, aa, lib, rk =
            line:match("^(%d+)\t(%d+)\t([^\t]*)\t([^\t]*)\t([^\t]*)\t([^\t]*)\t([^\t]*)\t(-?%d+)\t(.*)$")
        if p then
            path, rk = unesc(path), rk ~= "" and unesc(rk) or nil
            local tid = lookup_tid(rk, not rk and path)
            if not tid then
                tid = meta.next_id
                register_track(tid, path, unesc(title), unesc(artist), unesc(album), unesc(aa), tonumber(lib), rk)
            end
            p, s = tonumber(p), tonumber(s)
            if rows then rows[tid] = (rows[tid] or 0) + (p << 38) + s end
            if count then credit(tid, p, s) end
        end
        checkpoint()
    end
end

local function day_bit(date) return 1 << (tonumber(date:sub(9)) - 1) end

local function part_key(base, part)
    return base .. (part == 1 and "" or string.format(":%04d", part))
end

local VALUE_LIMIT = 256 * 1024
local function split_part(value, prefix)
    local stop = value:sub(1, VALUE_LIMIT - #prefix + 1):match("^.*()\n")
    if stop and stop > 1 then return prefix .. value:sub(1, stop - 1), value:sub(stop + 1) end
end

local function load_month(ym)
    if merged[ym] then return true end
    local key = "m:" .. ym
    local raw, err = plugin.storage.get(key, "")
    if err then return false end
    local mask = tonumber(raw:match("^days=(%d+)"))
    if mask then
        keys[key] = true
        decode(raw, nil, true)
    end
    merged[ym] = mask or 0
    return true
end

-- Keep saved counters packed. Only unsaved samples need a mutable table.
local pending, day_writes = {}, {}
local function pack_day(rows)
    local buf = {}
    for tid, ps in pairs(rows) do buf[#buf + 1] = string.pack("I4J", tid, ps) end
    return table.concat(buf)
end

local function each_day(date, fn, tail, saved_only)
    local day = days[date] or {}
    for i = tail and #day or 1, #day do
        local data = day[i]
        for pos = 1, #data, 12 do
            local tid, ps = string.unpack("I4J", data, pos)
            fn(tid, ps)
        end
    end
    if not saved_only then
        for tid, ps in pairs(pending[date] or {}) do fn(tid, ps) end
    end
end

local function delete_day(date, n)
    for i = n, 1, -1 do
        if not remove_key(part_key("d:" .. date, i)) then return false end
        coroutine.yield()
    end
    return true
end

local function load_day(date, keep_empty)
    if loaded[date] then return true end
    local ym = date:sub(1, 7)
    if not load_month(ym) then return false end
    local chunks = {}
    while true do
        local key = part_key("d:" .. date, #chunks + 1)
        local raw, err = plugin.storage.get(key, "")
        if err then return false end
        if raw == "" then break end
        keys[key], chunks[#chunks + 1] = true, raw
        checkpoint()
    end
    if #chunks > 0 then
        if (merged[ym] & day_bit(date) ~= 0) ~= (chunks[1]:match("^again\n") ~= nil) then
            if not delete_day(date, #chunks) then return false end
        else
            days[date] = {}
            for i, raw in ipairs(chunks) do
                local rows = {}
                decode(raw, rows, true)
                days[date][i] = pack_day(rows)
            end
        end
    end
    if days[date] or keep_empty then loaded[date] = true end
    return true
end

local function save_day(date)
    if not months or not loaded[date] then
        dirty[date] = 0
        return
    end
    local ym = date:sub(1, 7)
    if fold_retry[ym] == date then return end
    if not months[ym] then
        local now = os.time()
        if reset or (retry_range and now < retry_range) then
            dirty[date] = retry_range or 0
            return
        end
        local index = { ym }
        for month in pairs(months) do index[#index + 1] = month end
        table.sort(index)
        local _, err
        if retry_range then _, err = plugin.storage.get("range") end
        if err or not save("range", table.concat(index, " ")) then
            retry_range = now + C.RETRY_INTERVAL
            dirty[date] = retry_range
            return
        end
        months[ym], retry_range = true, nil
    end
    local base = "d:" .. date
    local day = days[date] or {}
    local attempt = day_writes[date]
    if attempt then
        local key = part_key(base, attempt.part)
        local _, err = plugin.storage.get(key)
        if err or not save(key, attempt.value) then
            dirty[date] = os.time() + C.RETRY_INTERVAL
            return
        end
        day[attempt.part], days[date], day_writes[date] = attempt.packed, day, nil
        local pending_rows = pending[date]
        for pos = 1, #attempt.delta, 12 do
            local tid, ps = string.unpack("I4J", attempt.delta, pos)
            local left = pending_rows[tid] - ps
            pending_rows[tid] = left ~= 0 and left or nil
        end
        if next(pending_rows) then dirty[date] = 0
        else pending[date], dirty[date] = nil, nil end
        return
    end
    local prefix = merged[ym] & day_bit(date) ~= 0 and "again\n" or ""
    local rows = {}
    if #day > 0 then
        each_day(date, function(tid, ps) rows[tid] = (rows[tid] or 0) + ps end, true)
    else rows = pending[date] end
    local part, value = math.max(1, #day), prefix .. encode(rows)
    local partial
    if #value > VALUE_LIMIT then
        part, rows = #day + 1, pending[date]
        local order = {}
        local raw = encode(rows, nil, order)
        value = prefix .. raw
        if #value > VALUE_LIMIT then
            value = split_part(raw, prefix)
            if value then
                partial = {}
                local i = 0
                for _ in value:sub(#prefix + 1):gmatch("[^\n]+") do
                    i = i + 1
                    local tid = order[i]
                    partial[tid] = rows[tid]
                end
                rows = partial
            end
        end
    end
    if not value then warn_save() end
    local packed = value and pack_day(rows)
    if packed and save(part_key(base, part), value) then
        day[part], days[date] = packed, day
        if partial then
            for tid in pairs(partial) do pending[date][tid] = nil end
            dirty[date] = 0
        else
            pending[date], dirty[date] = nil, nil
        end
    else
        if packed then
            -- A failed sync can leave the new value visible. Retry the same part.
            day_writes[date] = {
                part = part, value = value, packed = packed,
                delta = part > #day and packed or pack_day(pending[date]),
            }
        end
        dirty[date] = os.time() + C.RETRY_INTERVAL
    end
end

local function flush_today()
    local date = os.date("%Y-%m-%d")
    local state = dirty[date]
    if state == true or (state and os.time() >= state) then save_day(date) end
end

local function history_dates(index)
    return coroutine.wrap(function()
        for i = #index, 1, -1 do
            local ym = index[i]
            local y, m = tonumber(ym:sub(1, 4)), tonumber(ym:sub(6, 7))
            local count = civil_to_days(y + m // 12, m % 12 + 1, 1) - civil_to_days(y, m, 1)
            for day = count, 1, -1 do coroutine.yield(string.format("%s-%02d", ym, day)) end
        end
    end)
end

local function fold_day(ym, date)
    local key = "m:" .. ym
    local value, err = plugin.storage.get(key, "")
    if err then return end
    local stored = tonumber(value:match("^days=(%d+)"))
    -- Toggling also handles days reopened after a clock change.
    local mask = merged[ym] ~ day_bit(date)
    -- A failed sync can leave this exact fold visible. Write it again before deleting.
    if stored ~= mask then
        merging = ym
        local rows = {}
        if stored then decode(value, rows, false) end
        each_day(date, function(tid, ps)
            rows[tid] = (rows[tid] or 0) + ps
            checkpoint()
        end, false, true)
        value = encode(rows, mask)
        checkpoint()
        if not merging then return end
        merging = nil
        if #value > VALUE_LIMIT then
            full_months[ym] = true
            return
        end
    end
    if not save(key, value) then
        fold_retry[ym] = date
        return
    end
    local count = #days[date]
    merged[ym], fold_retry[ym], days[date], loaded[date] = mask, nil, nil, nil
    coroutine.yield()
    delete_day(date, count)
    return true
end

local function maintain_history()
    local cutoff = string.format("%04d-%02d-%02d", days_to_civil(civil_to_days(today_parts()) - 365))
    local groups = {}
    for date in pairs(days) do
        local ym = date:sub(1, 7)
        if fold_retry[ym] == date or (date < cutoff and not full_months[ym]) then
            groups[ym] = groups[ym] or {}
            table.insert(groups[ym], date)
        end
    end
    for ym, dates in pairs(groups) do
        local retry = fold_retry[ym]
        if not retry or fold_day(ym, retry) then
            table.sort(dates)
            for _, date in ipairs(dates) do
                if date ~= retry and (dirty[date] or not fold_day(ym, date)) then break end
                checkpoint()
            end
        end
        checkpoint()
    end
end

local function background()
    local index = {}
    repeat
        local value, err = plugin.storage.get("range", "")
        if err and reset then
            reset = nil
            plugin.show_toast(tr("Could not save statistics"), 3000)
        end
        if err then coroutine.yield()
        else
            months = {}
            if value ~= "" then keys.range = true end
            for ym in value:gmatch("%S+") do
                if ym:match("^%d%d%d%d%-%d%d$") then
                    months[ym], index[#index + 1] = true, ym
                end
            end
        end
    until months
    -- Older days may still need merging after time away or a failed write.
    local dates, retry, pending = history_dates(index), {}, {}
    local checked_day, next_check, last_today
    while true do
        local today = os.date("%Y-%m-%d")
        if last_today and last_today ~= today and not days[last_today] and not dirty[last_today] then
            loaded[last_today] = nil
        end
        last_today = today
        local ready = load_day(today, true)
        for date in pairs(dirty) do ready = load_day(date, true) and ready end
        if dates or #retry > 0 or #pending > 0 then
            for i = 1, 8 do
                local date = dates and dates() or table.remove(retry)
                if not date then
                    dates, retry, pending = nil, pending, {}
                    if not catalog_ready then
                        invalidate_summaries()
                        catalog_ready, refresh_due = true, true
                    end
                    break
                end
                if not load_day(date) then pending[#pending + 1] = date
                elseif catalog_ready then invalidate_summaries(); refresh_due = true end
                checkpoint()
            end
            collectgarbage("step", 128)
        end
        if reset and not dates then
            if ready and #retry + #pending == 0 then return reset() end
            reset = nil
            plugin.show_toast(tr("Could not save statistics"), 3000)
        end
        if catalog_ready and (checked_day ~= today or os.time() >= next_check) then
            maintain_history()
            checked_day, next_check = today, os.time() + C.RETRY_INTERVAL
        end
        coroutine.yield()
    end
end

local worker = coroutine.create(background)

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
        tid = lookup_tid(rkey, lpath),
        rkey = rkey, path = path, title = eff_title, artist = eff_artist, album = album or "",
        is_remote = remote, duration = tonumber(duration) or 0,
        active = not picked_up or (plugin.is_playing() == true and plugin.is_paused() ~= true),
        last_wall = os.time(), last_pos = picked_up and (tonumber(plugin.get_position()) or 0) or 0,
        listened = 0, uncommitted_sec = 0, counted = false,
    }
end

local function commit_or_credit_session(dt, cur_pos)
    if not session or dt <= 0 then return end
    if dt > C.SAMPLE_CAP then dt = C.SAMPLE_CAP end
    if cur_pos ~= nil and session.last_pos ~= nil and dt >= 2 and math.abs(cur_pos - session.last_pos) < 0.05 then
        return
    end
    session.listened = session.listened + dt
    local dur = session.duration
    local threshold = (dur and dur > 0) and math.min(dur / 2, 240) or 30
    if not session.tid then
        session.uncommitted_sec = session.uncommitted_sec + dt
        if session.listened < C.MIN_TRACK_CATALOG_SEC then return end
        session.tid = lookup_tid(session.rkey, not session.is_remote and session.path)
        if not session.tid then
            local lib_id, aa = 0, ""
            if not session.is_remote then
                local ok, md = pcall(plugin.get_track_metadata, session.path)
                if ok and md then lib_id, aa = md.id or 0, md.album_artist or "" end
            end
            session.tid = meta.next_id
            register_track(session.tid, session.path, session.title, session.artist, session.album, aa, lib_id, session.rkey)
        end
        dt, session.uncommitted_sec = session.uncommitted_sec, 0
    end
    local play = (not session.counted and session.listened >= threshold) and 1 or 0
    if play == 1 then session.counted = true end
    local date, tid = os.date("%Y-%m-%d"), session.tid
    local rows = pending[date] or {}
    pending[date] = rows
    -- A clock change can put a live sample in a month being merged.
    if merging == date:sub(1, 7) then merging = nil end
    rows[tid] = (rows[tid] or 0) + (play << 38) + dt
    -- A number schedules a retry. Live samples wait for the track to end.
    dirty[date] = dirty[date] or true
    credit(tid, play, dt)
    live_sec_unrendered = live_sec_unrendered + dt
    for _, cached in pairs(summary_cache) do cached.total_sec = cached.total_sec + dt end
    if play == 1 then invalidate_summaries() end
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
            if eof and not closing then session = nil; flush_today() end
            return
        end
        if closing and allow_credit and session.active and dt > 0 then commit_or_credit_session(dt, nil) end
        session.last_wall = now
        session.active = false
        return
    end
    local paused = plugin.is_paused() == true
    local playing_now = plugin.is_playing() == true and not paused
    local dur = tonumber(plugin.get_duration()) or 0
    if dur > 0 and session.duration <= 0 then session.duration = dur end
    local pos = tonumber(plugin.get_position())
    if allow_credit and session.active and (playing_now or closing) and dt > 0 then
        commit_or_credit_session(dt, pos)
    end
    if pos ~= nil then session.last_pos = pos end
    session.last_wall = now
    local finished = session.active and not playing_now and not paused
    session.active = playing_now
    if finished and not closing then flush_today() end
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

local function for_each_period_slice(period, fn)
    local today = civil_to_days(today_parts())
    local span = period == "week" and 7 or (period == "month" and 30 or 365)
    for serial = today - span + 1, today do
        local date = string.format("%04d-%02d-%02d", days_to_civil(serial))
        if days[date] or pending[date] then
            each_day(date, function(tid, ps) fn(tid, ps >> 38, ps & 0x3FFFFFFFFF) end)
        end
    end
end

local function artist_name_by_id(aid) return artist_names[aid] or "" end
local function album_sort_key(albid) return (album_name(albid) or "") .. "\0" .. (album_artist(albid) or "") end
local function song_sort_key(tid) return (tr_title[tid] or "") .. "\0" .. track_artist_name(tid) end

-- Rolling periods can visit dense IDs in reverse order.
local function counters()
    return table.create(meta.next_id)
end

local function compute_period_summary(period)
    local today_serial = civil_to_days(today_parts())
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
    local seen_song, seen_alb, art_plays, art_sec = counters(), counters(), counters(), counters()

    for_each_period_slice(period, function(tid, p, sc)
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
    if catalog_ready then summary_cache[period] = res end
    return res
end

local function build_top_artists(period)
    local ap, as
    if period == "all" then
        ap, as = all_artist_plays, all_artist_sec
    else
        ap, as = counters(), counters()
        for_each_period_slice(period, function(tid, p, sc)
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
    local alp, als, top_tid, top_p, played = counters(), counters(), counters(), counters(), counters()
    local function acc_track(tid, p, sc)
        local albid = p > 0 and tr_path[tid] and get_albid(tid) or 0
        if albid > 0 then
            played[tid] = true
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
        for_each_period_slice(period, acc_track)
    end
    local ids = top_k_ids(alp, als, album_sort_key, C.MAX_LIST_ROWS)
    local out = {}
    for i = 1, #ids do
        local albid = ids[i]
        out[i] = {
            albid = albid,
            name = album_name(albid) or "",
            album_artist = album_artist(albid) or "",
            plays = alp[albid] or 0,
            top_tid = top_tid[albid],
            played = played,
        }
    end
    return out
end

local function build_top_songs(period, filter_aid)
    local ps_tbl
    if period == "all" then
        ps_tbl = all_ps
    else
        ps_tbl = counters()
        for_each_period_slice(period, function(tid, p, sc)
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

--------------------------------------------------------------------------------
-- Unified async artwork & avatar resolution (batched UI refresh, disk-cached)
--------------------------------------------------------------------------------
local ART = {
    generation = 0, probes = {}, song_pending = {},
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
    return (album_artist(albid) or "") .. "\0" .. (album_name(albid) or "")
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
    local filters = {}
    local art = track_artist_name(tid)
    if art ~= "" then filters.artist = art end
    if albid > 0 and album_name(albid) ~= "" then filters.album = album_name(albid) end
    if next(filters) then
        local ok2, songs = pcall(plugin.library_get_songs, 0, 100, filters)
        if ok2 and type(songs) == "table" then
            for i = 1, #songs do
                if songs[i].path == path and songs[i].id and songs[i].id > 0 then
                    if songs[i].id <= C.MAX_PACKED_LIB_ID then
                        tr_ids[tid] = pack_ids(aid, albid, songs[i].id)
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
    return #ART.probes == 0 and ART.cover_in_flight == 0 and #ART.cover_queue == 0 and not ART.thumb_in_flight and #ART.thumb_queue == 0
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

-- Resume at most eight SD probes per tick, even on a long list.
local function queue_probe(fn)
    ART.probes[#ART.probes + 1] = fn
end

local function pump_probes()
    for i = 1, 8 do
        local job = ART.play or ART.probes[1]
        if not job or os.clock() >= deadline then break end
        if type(job) == "function" then
            job = coroutine.create(job)
            ART.probes[1] = job
        end
        local ok, err = coroutine.resume(job)
        if not ok then error(err) end
        if coroutine.status(job) == "dead" then
            if job == ART.probes[1] then table.remove(ART.probes, 1) else ART.play = nil end
        end
    end
end

local function probe_file(path)
    coroutine.yield()
    return file_exists(path)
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
    if probe_file(dest) then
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
        local generation = ART.generation
        local ok, queued, err = pcall(plugin.library_album_cover_async, job.lib_id, 72, function(bmp_path, cb_err)
            if generation ~= ART.generation then return end
            ART.cover_in_flight = math.max(0, ART.cover_in_flight - 1)
            if bmp_path and bmp_path ~= "" and not cb_err then
                local abs_p = abs_icon_path(bmp_path)
                if abs_p:lower():sub(-4) == ".bmp" then
                    queue_probe(function() convert_bmp_cover(abs_p, job.tid) end)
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
    local generation = ART.generation
    local function handle_result(out_path, err)
        if generation ~= ART.generation then return end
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
            if probe_file(p) then return p end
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
    if probe_file(dest) then
        local r = abs_icon_path(dest)
        ART.album_cover_cache[akey] = r
        return r
    end
    return nil
end

local function probe_artist(name, aid)
    local dest = get_cache_dir() .. "/a_" .. hash16(name) .. ".bin"
    if probe_file(dest) then
        local r = abs_icon_path(dest)
        set_artist_avatar(name, r)
        mark_icon_ready(true)
        return
    end
    local paths = artist_index[aid] or {}
    if type(paths) == "number" then paths = { tr_path[paths], best = paths } end
    local fallback_tid = paths.best
    local src = find_artist_image_file(paths)
    if src then
        ART.thumb_queue[#ART.thumb_queue + 1] = { kind = "artist", key = name, src = src, dest = dest, fallback_tid = fallback_tid, retries = 0 }
        pump_thumb_queue()
        return
    end
    if fallback_tid then
        local hit = cached_album_bin(fallback_tid)
        if hit then
            ART.cover_cache[fallback_tid] = hit
            set_artist_avatar(name, hit)
            mark_icon_ready(true)
            return
        end
        enqueue_cover_job(fallback_tid, name)
    else
        set_artist_avatar(name, false)
    end
end

local function request_artist_avatar(ent)
    local name = ent.name or ""
    if ART.artist_avatar_cache[name] == nil and not ART.artist_pending[name] then
        ART.artist_pending[name] = true
        queue_probe(function() probe_artist(name, ent.aid) end)
    end
    return ART.artist_avatar_cache[name] or C.ICON_FALLBACK_ARTIST
end

local function request_song_cover(tid)
    if tid and ART.cover_cache[tid] == nil and not ART.song_pending[tid] and not ART.cover_waiters[tid] then
        ART.song_pending[tid] = true
        queue_probe(function()
            local hit = cached_album_bin(tid)
            ART.song_pending[tid] = nil
            if hit then
                resolve_cover(tid, hit)
                mark_icon_ready(true)
            else
                enqueue_cover_job(tid, nil)
            end
        end)
    end
    return ART.cover_cache[tid] or C.ICON_FALLBACK_ALBUM
end

--------------------------------------------------------------------------------
-- UI screens
--------------------------------------------------------------------------------
-- Share of each album's songs played in the shown period, one database lookup per step.
-- The list is redrawn once per call, never per row: a long list is slow to rebuild.
local function queue_album_shares(entries, first, last)
    queue_probe(function()
        local found = false
        for i = first, math.min(last, #entries) do
            coroutine.yield()
            if ART.shares ~= entries then return end -- another list was opened
            local ent = entries[i]
            -- get_album_tracks() would also open every file.
            local ok, songs, total = pcall(plugin.library_get_songs, 0, 200, {
                album = ent.name, album_artist = ent.album_artist,
            })
            if ok and type(songs) == "table" and #songs == total then
                local n = 0
                for k = 1, #songs do
                    local tid = id_by_path(songs[k].path)
                    if tid and ent.played[tid] then n = n + 1 end
                end
                if n > 0 then ent.share, found = n * 100 // total, true end
            end
        end
        if found then ART.pending_ui_updates = ART.pending_ui_updates + 1 end
    end)
end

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
            local share = ent.share and " · " .. string.format(tr("%d%% of album"), ent.share) or ""
            rows[i] = { label = display_album(ent.name) .. "\n" .. display_artist(ent.album_artist) .. " · " .. fmt_plays(ent.plays) .. share, icon = request_song_cover(ent.top_tid), wrap = true }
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
    local generation = ART.generation
    local st = {
        kind = kind, title = title, items = entries,
        on_select = function(idx)
            if generation == ART.generation and entries[idx] then on_pick(entries[idx]) end
        end,
    }
    st.handle = plugin.show_list(title, build_list_rows(st), st.on_select)
    if st.handle then
        ART.list_stack[#ART.list_stack + 1] = st
        while #ART.list_stack > 4 do table.remove(ART.list_stack, 1) end
    end
end

local function play_song_entry(ent)
    ART.play = nil
    local pth = tr_path[ent.tid]
    if is_local_path(pth) and file_exists(pth) then plugin.play_file(pth)
    else plugin.show_toast(tr("Track not available"), 2500) end
end

local function play_album_entry(ent)
    ART.play = nil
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
        for tid = 1, meta.next_id - 1 do
            local pth = tr_path[tid]
            if get_albid(tid) == ent.albid and is_local_path(pth) then
                played[#played + 1] = tid
            end
        end
        table.sort(played, function(a, b) return ((all_ps[a] or 0) >> 38) > ((all_ps[b] or 0) >> 38) end)
        tracks = {}
        ART.play = coroutine.create(function()
            for _, tid in ipairs(played) do
                if probe_file(tr_path[tid]) then tracks[#tracks + 1] = tr_path[tid] end
            end
            if #tracks > 0 then plugin.play_list(tracks, 1)
            else plugin.show_toast(tr("Track not available"), 2500) end
        end)
        return
    end
    if #tracks > 0 then plugin.play_list(tracks, 1)
    else plugin.show_toast(tr("Track not available"), 2500) end
end

open_artist_songs = function(ent) show_ranked_list("songs", display_artist(ent.name), build_top_songs(meta.period, ent.aid), play_song_entry) end
local function open_all_artists() show_ranked_list("artists", tr("All artists"), build_top_artists(meta.period), open_artist_songs) end
local function open_top_albums()
    local entries = build_top_albums(meta.period)
    ART.shares = entries
    queue_album_shares(entries, 1, C.FIRST_ROWS) -- before the covers, for the rows on screen
    show_ranked_list("albums", tr("Top albums"), entries, play_album_entry)
    queue_album_shares(entries, C.FIRST_ROWS + 1, #entries)
end
local function open_top_songs() show_ranked_list("songs", tr("Top songs"), build_top_songs(meta.period, nil), play_song_entry) end

local function do_reset()
    local queue = {}
    for key in pairs(keys) do queue[#queue + 1] = key end
    -- Delete days before months, last part first. Keep range until done.
    table.sort(queue, function(a, b)
        if a:sub(1, 1) == b:sub(1, 1) then return a > b end
        return a:sub(1, 1) == "d" or b == "range"
    end)
    months, retry_range, merging, fold_retry, full_months = nil, nil, nil, {}, {}
    meta.next_id, meta.all_sec, meta.all_plays = 1, 0, 0
    artist_names, intern_artist = catalog()
    albums, intern_album = catalog()
    tr_path, intern_path, id_by_path = catalog()
    tr_title, tr_ids, tr_aa, tr_rkey, id_by_rkey, all_ps = {}, {}, {}, {}, {}, {}
    all_song_count, all_artist_count, all_album_count = 0, 0, 0
    all_artist_plays, all_artist_sec, played_albums = {}, {}, {}
    artist_index = {}
    days, loaded, merged, dirty, pending, day_writes = {}, {}, {}, {}, {}, {}
    catalog_ready, warned, refresh_due = false, false, false
    period_dirty = 0
    ART.generation = ART.generation + 1
    ART.play = nil
    ART.probes, ART.song_pending, ART.list_stack = {}, {}, {}
    ART.cover_in_flight, ART.thumb_in_flight, ART.thumb_retry_wait, ART.pending_ui_updates = 0, false, false, 0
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
    if main_handle and plugin.is_settings_showing(main_handle) then render_main(true) end
    for i, key in ipairs(queue) do
        if not remove_key(key) then
            plugin.show_toast(tr("Could not save statistics"), 3000)
            break
        end
        if i % 3 == 0 then coroutine.yield() end
    end
    if not next(keys) then plugin.show_toast(tr("Statistics cleared"), 2000) end
    reset, worker = nil, coroutine.create(background)
end

local function confirm_reset()
    plugin.show_confirmation(tr("Reset listening statistics?"), tr("Reset"), function()
        if worker then reset = do_reset
        else plugin.show_toast(tr("Could not save statistics"), 3000) end
    end)
end

local function set_period(p)
    if meta.period == p then return end
    meta.period = p
    period_dirty = 0
    update_period()
    render_main(true)
end

local PERIODS = { "week", "month", "year", "all" }
local PERIOD_LABELS = { week = "Week", month = "Month", year = "Year", all = "All time" }

render_main = function(update)
    local summary = compute_period_summary(meta.period)
    last_caption_refresh_wall, live_sec_unrendered = os.time(), 0
    local rows = {}
    if summary.total_plays == 0 then
        rows[#rows + 1] = { type = "text", label = tr("No plays in this period yet."), wrap = true }
    else
        local generation = ART.generation
        for i = 1, #summary.top3 do
            local ent = summary.top3[i]
            rows[#rows + 1] = {
                type = "row", icon = request_artist_avatar(ent),
                label = display_artist(ent.name) .. " · " .. fmt_plays(ent.plays), wrap = true,
                on_select = function()
                    if generation == ART.generation then open_artist_songs(ent) end
                end,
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
    if h then main_handle, refresh_due = h, false end
end

local function on_background_tick()
    local now = os.time()
    if session and (now < session.last_wall or now - session.last_wall >= C.SAMPLE_INTERVAL) then
        sample_session(true, false)
    end

    deadline = os.clock() + 0.004
    if worker and not coroutine.resume(worker) then
        worker, reset = nil, nil
        plugin.show_toast(tr("Could not save statistics"), 3000)
    end
    update_period()
    local today = os.date("%Y-%m-%d")
    for date, state in pairs(dirty) do
        if loaded[date] and ((state == true and date ~= today) or (state ~= true and now >= state)) then
            save_day(date)
            break
        end
    end
    if refresh_due or (live_sec_unrendered > 0 and now - last_caption_refresh_wall >= C.CAPTION_REFRESH_INTERVAL) then
        if main_handle and plugin.is_settings_showing(main_handle) then render_main(true) end
    end
    pump_probes()
    if ART.thumb_retry_wait and not ART.thumb_in_flight and #ART.thumb_queue > 0 then pump_thumb_queue() end
    if #ART.cover_queue > 0 and ART.cover_in_flight < C.MAX_COVER_IN_FLIGHT then pump_cover_queue() end
    if ART.pending_ui_updates > 0 then flush_ui_batch() end
end

local function ensure_timer()
    if timer_handle ~= nil then return end
    local ok, h = pcall(plugin.set_interval, 1, on_background_tick)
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
update_period()

plugin.on("track_started", function(title, artist, album, duration, provider, track_id, primary_artist)
    ART.play = nil
    if session then sample_session(true, true); flush_today() end
    start_session(title, artist, album, duration, provider, track_id, primary_artist, false)
end)

plugin.on("paused", function()
    if session then sample_session(true, true); session.active = false; flush_today() end
end)

plugin.on("resumed", function()
    if session then
        session.last_wall = os.time()
        session.last_pos = tonumber(plugin.get_position()) or session.last_pos
        session.active = true
    end
end)

plugin.on("stopped", function()
    ART.play = nil
    if session then sample_session(true, true); session = nil; flush_today() end
end)

plugin.on("suspending", function()
    if session then sample_session(true, true); session.active = false end
    flush_today()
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
