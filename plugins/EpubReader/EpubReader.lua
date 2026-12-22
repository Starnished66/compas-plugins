plugin.define({
    id = "example.epub_reader",
    name = "EPUB Reader",
    version = "2.4.2",
    api_min = 19,
})

-- Translations for plugin.tr. Strings the player already knows (Small,
-- Large, Custom) are left out so its own catalog supplies them. pt covers
-- pt_BR and pt_PT.
local T = {
    de = {
        ["Opening book"] = "Buch wird geöffnet",
        ["Chapters"] = "Kapitel",
        ["Font size"] = "Schriftgröße",
        ["Background colour"] = "Hintergrundfarbe",
        ["Normal"] = "Normal",
        ["Extra large"] = "Extragroß",
        ["Theme"] = "Design",
        ["Sepia"] = "Sepia",
        ["White"] = "Weiß",
        ["Dark"] = "Dunkel",
        ["Black"] = "Schwarz",
        ["Nothing to read"] = "Nichts zu lesen",
        ["End of book"] = "Ende des Buches",
        ["Empty spine"] = "Leere Kapitelliste",
        ["Spine truncated"] = "Kapitelliste gekürzt",
        ["Preparing pictures. This may take a while."] = "Bilder werden vorbereitet. Das kann dauern.",
        ["No EPUB books found\nCopy EPUB files into the Books folder on your SD card."] = "Keine EPUB-Bücher gefunden\nKopiere EPUB-Dateien in den Ordner Books auf deiner SD-Karte.",
        ["Refresh library"] = "Bibliothek aktualisieren",
        ["Section %d"] = "Abschnitt %d",
        ["EPUB Reader"] = "EPUB-Leser",
        ["No OPF in container.xml"] = "Kein OPF in container.xml",
        ["Missing manifest item"] = "Manifest-Eintrag fehlt",
        ["Failed to read chapter"] = "Kapitel konnte nicht gelesen werden",
        ["Failed to parse chapter"] = "Kapitel konnte nicht verarbeitet werden",
        ["unavailable"] = "nicht verfügbar",
        ["This book is too large to open"] = "Dieses Buch ist zu groß zum Öffnen",
        ["This book is damaged or not a valid EPUB"] = "Dieses Buch ist beschädigt oder keine gültige EPUB-Datei",
        ["This book is protected (DRM) and cannot be opened"] = "Dieses Buch ist geschützt (DRM) und kann nicht geöffnet werden",
        ["Could not open this book"] = "Dieses Buch konnte nicht geöffnet werden",
        ["Add bookmark"] = "Lesezeichen hinzufügen",
        ["Bookmarks"] = "Lesezeichen",
        ["Bookmark added"] = "Lesezeichen hinzugefügt",
        ["Bookmark added, oldest removed"] = "Lesezeichen hinzugefügt, ältestes entfernt",
        ["Bookmark deleted"] = "Lesezeichen gelöscht",
        ["No bookmarks"] = "Keine Lesezeichen",
        ["Delete bookmark"] = "Lesezeichen löschen",
        ["Open the book first"] = "Buch zuerst öffnen",
        ["Page %d"] = "Seite %d",
        ["Could not save bookmark"] = "Lesezeichen konnte nicht gespeichert werden",
        ["Could not delete bookmark"] = "Lesezeichen konnte nicht gelöscht werden",
    },
    es = {
        ["Opening book"] = "Abriendo libro",
        ["Chapters"] = "Capítulos",
        ["Font size"] = "Tamaño de letra",
        ["Background colour"] = "Color de fondo",
        ["Normal"] = "Normal",
        ["Extra large"] = "Muy grande",
        ["Theme"] = "Tema",
        ["Sepia"] = "Sepia",
        ["White"] = "Blanco",
        ["Dark"] = "Oscuro",
        ["Black"] = "Negro",
        ["Nothing to read"] = "Nada que leer",
        ["End of book"] = "Fin del libro",
        ["Empty spine"] = "Sin capítulos",
        ["Spine truncated"] = "Capítulos truncados",
        ["Preparing pictures. This may take a while."] = "Preparando imágenes. Esto puede tardar.",
        ["No EPUB books found\nCopy EPUB files into the Books folder on your SD card."] = "No se encontraron libros EPUB\nCopia archivos EPUB a la carpeta Books de tu tarjeta SD.",
        ["Refresh library"] = "Refrescar biblioteca",
        ["Section %d"] = "Sección %d",
        ["EPUB Reader"] = "Lector EPUB",
        ["No OPF in container.xml"] = "No hay OPF en container.xml",
        ["Missing manifest item"] = "Falta un elemento del manifiesto",
        ["Failed to read chapter"] = "No se pudo leer el capítulo",
        ["Failed to parse chapter"] = "No se pudo procesar el capítulo",
        ["unavailable"] = "no disponible",
        ["This book is too large to open"] = "Este libro es demasiado grande para abrirlo",
        ["This book is damaged or not a valid EPUB"] = "Este libro está dañado o no es un EPUB válido",
        ["This book is protected (DRM) and cannot be opened"] = "Este libro está protegido (DRM) y no se puede abrir",
        ["Could not open this book"] = "No se pudo abrir este libro",
        ["Add bookmark"] = "Añadir marcador",
        ["Bookmarks"] = "Marcadores",
        ["Bookmark added"] = "Marcador añadido",
        ["Bookmark added, oldest removed"] = "Marcador añadido, se eliminó el más antiguo",
        ["Bookmark deleted"] = "Marcador eliminado",
        ["No bookmarks"] = "Sin marcadores",
        ["Delete bookmark"] = "Eliminar marcador",
        ["Open the book first"] = "Abre el libro primero",
        ["Page %d"] = "Página %d",
        ["Could not save bookmark"] = "No se pudo guardar el marcador",
        ["Could not delete bookmark"] = "No se pudo eliminar el marcador",
    },
    fi = {
        ["Opening book"] = "Avataan kirjaa",
        ["Chapters"] = "Luvut",
        ["Font size"] = "Fontin koko",
        ["Background colour"] = "Taustaväri",
        ["Normal"] = "Normaali",
        ["Extra large"] = "Erittäin suuri",
        ["Theme"] = "Teema",
        ["Sepia"] = "Seepia",
        ["White"] = "Valkoinen",
        ["Dark"] = "Tumma",
        ["Black"] = "Musta",
        ["Nothing to read"] = "Ei luettavaa",
        ["End of book"] = "Kirjan loppu",
        ["Empty spine"] = "Tyhjä sisällysluettelo",
        ["Spine truncated"] = "Sisällysluettelo katkaistu",
        ["Preparing pictures. This may take a while."] = "Valmistellaan kuvia. Tämä voi kestää.",
        ["No EPUB books found\nCopy EPUB files into the Books folder on your SD card."] = "EPUB-kirjoja ei löytynyt\nKopioi EPUB-tiedostot SD-korttisi Books-kansioon.",
        ["Refresh library"] = "Päivitä kirjasto",
        ["Section %d"] = "Osa %d",
        ["EPUB Reader"] = "EPUB-lukija",
        ["No OPF in container.xml"] = "container.xml:ssä ei ole OPF-tiedostoa",
        ["Missing manifest item"] = "Manifestin kohde puuttuu",
        ["Failed to read chapter"] = "Luvun lukeminen epäonnistui",
        ["Failed to parse chapter"] = "Luvun jäsentäminen epäonnistui",
        ["unavailable"] = "ei saatavilla",
        ["This book is too large to open"] = "Tämä kirja on liian suuri avattavaksi",
        ["This book is damaged or not a valid EPUB"] = "Tämä kirja on vioittunut tai ei ole kelvollinen EPUB",
        ["This book is protected (DRM) and cannot be opened"] = "Tämä kirja on suojattu (DRM), eikä sitä voi avata",
        ["Could not open this book"] = "Kirjaa ei voitu avata",
        ["Add bookmark"] = "Lisää kirjanmerkki",
        ["Bookmarks"] = "Kirjanmerkit",
        ["Bookmark added"] = "Kirjanmerkki lisätty",
        ["Bookmark added, oldest removed"] = "Kirjanmerkki lisätty, vanhin poistettu",
        ["Bookmark deleted"] = "Kirjanmerkki poistettu",
        ["No bookmarks"] = "Ei kirjanmerkkejä",
        ["Delete bookmark"] = "Poista kirjanmerkki",
        ["Open the book first"] = "Avaa kirja ensin",
        ["Page %d"] = "Sivu %d",
        ["Could not save bookmark"] = "Kirjanmerkkiä ei voitu tallentaa",
        ["Could not delete bookmark"] = "Kirjanmerkkiä ei voitu poistaa",
    },
    fr = {
        ["Opening book"] = "Ouverture du livre",
        ["Chapters"] = "Chapitres",
        ["Font size"] = "Taille de police",
        ["Background colour"] = "Couleur de fond",
        ["Normal"] = "Normale",
        ["Extra large"] = "Très grand",
        ["Theme"] = "Thème",
        ["Sepia"] = "Sépia",
        ["White"] = "Blanc",
        ["Dark"] = "Sombre",
        ["Black"] = "Noir",
        ["Nothing to read"] = "Rien à lire",
        ["End of book"] = "Fin du livre",
        ["Empty spine"] = "Livre sans chapitres",
        ["Spine truncated"] = "Liste des chapitres tronquée",
        ["Preparing pictures. This may take a while."] = "Préparation des images. Cela peut prendre du temps.",
        ["No EPUB books found\nCopy EPUB files into the Books folder on your SD card."] = "Aucun livre EPUB trouvé\nCopiez des fichiers EPUB dans le dossier Books de votre carte SD.",
        ["Refresh library"] = "Actualiser la bibliothèque",
        ["Section %d"] = "Section %d",
        ["EPUB Reader"] = "Lecteur EPUB",
        ["No OPF in container.xml"] = "Pas d'OPF dans container.xml",
        ["Missing manifest item"] = "Élément du manifeste manquant",
        ["Failed to read chapter"] = "Échec de lecture du chapitre",
        ["Failed to parse chapter"] = "Échec d'analyse du chapitre",
        ["unavailable"] = "indisponible",
        ["This book is too large to open"] = "Ce livre est trop volumineux pour être ouvert",
        ["This book is damaged or not a valid EPUB"] = "Ce livre est endommagé ou n'est pas un EPUB valide",
        ["This book is protected (DRM) and cannot be opened"] = "Ce livre est protégé (DRM) et ne peut pas être ouvert",
        ["Could not open this book"] = "Impossible d'ouvrir ce livre",
        ["Add bookmark"] = "Ajouter un marque-page",
        ["Bookmarks"] = "Marque-pages",
        ["Bookmark added"] = "Marque-page ajouté",
        ["Bookmark added, oldest removed"] = "Marque-page ajouté, le plus ancien supprimé",
        ["Bookmark deleted"] = "Marque-page supprimé",
        ["No bookmarks"] = "Aucun marque-page",
        ["Delete bookmark"] = "Supprimer le marque-page",
        ["Open the book first"] = "Ouvrez d'abord le livre",
        ["Page %d"] = "Page %d",
        ["Could not save bookmark"] = "Impossible d'enregistrer le marque-page",
        ["Could not delete bookmark"] = "Impossible de supprimer le marque-page",
    },
    it = {
        ["Opening book"] = "Apertura del libro",
        ["Chapters"] = "Capitoli",
        ["Font size"] = "Dimensione carattere",
        ["Background colour"] = "Colore di sfondo",
        ["Normal"] = "Normale",
        ["Extra large"] = "Molto grande",
        ["Theme"] = "Tema",
        ["Sepia"] = "Seppia",
        ["White"] = "Bianco",
        ["Dark"] = "Scuro",
        ["Black"] = "Nero",
        ["Nothing to read"] = "Niente da leggere",
        ["End of book"] = "Fine del libro",
        ["Empty spine"] = "Nessun capitolo",
        ["Spine truncated"] = "Capitoli troncati",
        ["Preparing pictures. This may take a while."] = "Preparazione delle immagini. Potrebbe volerci un po'.",
        ["No EPUB books found\nCopy EPUB files into the Books folder on your SD card."] = "Nessun libro EPUB trovato\nCopia i file EPUB nella cartella Books della tua scheda SD.",
        ["Refresh library"] = "Aggiorna libreria",
        ["Section %d"] = "Sezione %d",
        ["EPUB Reader"] = "Lettore EPUB",
        ["No OPF in container.xml"] = "Nessun OPF in container.xml",
        ["Missing manifest item"] = "Elemento del manifest mancante",
        ["Failed to read chapter"] = "Lettura del capitolo non riuscita",
        ["Failed to parse chapter"] = "Analisi del capitolo non riuscita",
        ["unavailable"] = "non disponibile",
        ["This book is too large to open"] = "Questo libro è troppo grande per essere aperto",
        ["This book is damaged or not a valid EPUB"] = "Questo libro è danneggiato o non è un EPUB valido",
        ["This book is protected (DRM) and cannot be opened"] = "Questo libro è protetto (DRM) e non può essere aperto",
        ["Could not open this book"] = "Impossibile aprire questo libro",
        ["Add bookmark"] = "Aggiungi segnalibro",
        ["Bookmarks"] = "Segnalibri",
        ["Bookmark added"] = "Segnalibro aggiunto",
        ["Bookmark added, oldest removed"] = "Segnalibro aggiunto, rimosso il più vecchio",
        ["Bookmark deleted"] = "Segnalibro eliminato",
        ["No bookmarks"] = "Nessun segnalibro",
        ["Delete bookmark"] = "Elimina segnalibro",
        ["Open the book first"] = "Apri prima il libro",
        ["Page %d"] = "Pagina %d",
        ["Could not save bookmark"] = "Impossibile salvare il segnalibro",
        ["Could not delete bookmark"] = "Impossibile eliminare il segnalibro",
    },
    ja = {
        ["Opening book"] = "本を開いています",
        ["Chapters"] = "章",
        ["Font size"] = "文字サイズ",
        ["Background colour"] = "背景色",
        ["Normal"] = "標準",
        ["Extra large"] = "特大",
        ["Theme"] = "テーマ",
        ["Sepia"] = "セピア",
        ["White"] = "白",
        ["Dark"] = "ダーク",
        ["Black"] = "黒",
        ["Nothing to read"] = "読む内容がありません",
        ["End of book"] = "本の終わり",
        ["Empty spine"] = "章がありません",
        ["Spine truncated"] = "章を一部省略しました",
        ["Preparing pictures. This may take a while."] = "画像を準備中です。時間がかかる場合があります。",
        ["No EPUB books found\nCopy EPUB files into the Books folder on your SD card."] = "EPUB の本が見つかりません\nEPUB ファイルを SD カードの Books フォルダにコピーしてください。",
        ["Refresh library"] = "ライブラリを更新",
        ["Section %d"] = "セクション %d",
        ["EPUB Reader"] = "EPUB リーダー",
        ["No OPF in container.xml"] = "container.xml に OPF がありません",
        ["Missing manifest item"] = "マニフェスト項目がありません",
        ["Failed to read chapter"] = "章を読み込めませんでした",
        ["Failed to parse chapter"] = "章を解析できませんでした",
        ["unavailable"] = "利用できません",
        ["This book is too large to open"] = "この本は大きすぎて開けません",
        ["This book is damaged or not a valid EPUB"] = "この本は破損しているか、有効な EPUB ではありません",
        ["This book is protected (DRM) and cannot be opened"] = "この本は保護(DRM)されているため開けません",
        ["Could not open this book"] = "この本を開けませんでした",
        ["Add bookmark"] = "ブックマークを追加",
        ["Bookmarks"] = "ブックマーク",
        ["Bookmark added"] = "ブックマークを追加しました",
        ["Bookmark added, oldest removed"] = "ブックマークを追加し、最も古いものを削除しました",
        ["Bookmark deleted"] = "ブックマークを削除しました",
        ["No bookmarks"] = "ブックマークがありません",
        ["Delete bookmark"] = "ブックマークを削除",
        ["Open the book first"] = "先に本を開いてください",
        ["Page %d"] = "%d ページ",
        ["Could not save bookmark"] = "ブックマークを保存できませんでした",
        ["Could not delete bookmark"] = "ブックマークを削除できませんでした",
    },
    nl = {
        ["Opening book"] = "Boek openen",
        ["Chapters"] = "Hoofdstukken",
        ["Font size"] = "Lettergrootte",
        ["Background colour"] = "Achtergrondkleur",
        ["Normal"] = "Normaal",
        ["Extra large"] = "Extra groot",
        ["Theme"] = "Thema",
        ["Sepia"] = "Sepia",
        ["White"] = "Wit",
        ["Dark"] = "Donker",
        ["Black"] = "Zwart",
        ["Nothing to read"] = "Niets om te lezen",
        ["End of book"] = "Einde van het boek",
        ["Empty spine"] = "Geen hoofdstukken",
        ["Spine truncated"] = "Hoofdstukken ingekort",
        ["Preparing pictures. This may take a while."] = "Afbeeldingen voorbereiden. Dit kan even duren.",
        ["No EPUB books found\nCopy EPUB files into the Books folder on your SD card."] = "Geen EPUB-boeken gevonden\nKopieer EPUB-bestanden naar de map Books op je SD-kaart.",
        ["Refresh library"] = "Bibliotheek vernieuwen",
        ["Section %d"] = "Sectie %d",
        ["EPUB Reader"] = "EPUB-lezer",
        ["No OPF in container.xml"] = "Geen OPF in container.xml",
        ["Missing manifest item"] = "Manifestitem ontbreekt",
        ["Failed to read chapter"] = "Hoofdstuk lezen mislukt",
        ["Failed to parse chapter"] = "Hoofdstuk verwerken mislukt",
        ["unavailable"] = "niet beschikbaar",
        ["This book is too large to open"] = "Dit boek is te groot om te openen",
        ["This book is damaged or not a valid EPUB"] = "Dit boek is beschadigd of geen geldige EPUB",
        ["This book is protected (DRM) and cannot be opened"] = "Dit boek is beveiligd (DRM) en kan niet worden geopend",
        ["Could not open this book"] = "Dit boek kon niet worden geopend",
        ["Add bookmark"] = "Bladwijzer toevoegen",
        ["Bookmarks"] = "Bladwijzers",
        ["Bookmark added"] = "Bladwijzer toegevoegd",
        ["Bookmark added, oldest removed"] = "Bladwijzer toegevoegd, oudste verwijderd",
        ["Bookmark deleted"] = "Bladwijzer verwijderd",
        ["No bookmarks"] = "Geen bladwijzers",
        ["Delete bookmark"] = "Bladwijzer verwijderen",
        ["Open the book first"] = "Open eerst het boek",
        ["Page %d"] = "Pagina %d",
        ["Could not save bookmark"] = "Bladwijzer kon niet worden opgeslagen",
        ["Could not delete bookmark"] = "Bladwijzer kon niet worden verwijderd",
    },
    pt = {
        ["Opening book"] = "Abrindo livro",
        ["Chapters"] = "Capítulos",
        ["Font size"] = "Tamanho da fonte",
        ["Background colour"] = "Cor de fundo",
        ["Normal"] = "Normal",
        ["Extra large"] = "Extra grande",
        ["Theme"] = "Tema",
        ["Sepia"] = "Sépia",
        ["White"] = "Branco",
        ["Dark"] = "Escuro",
        ["Black"] = "Preto",
        ["Nothing to read"] = "Nada para ler",
        ["End of book"] = "Fim do livro",
        ["Empty spine"] = "Sem capítulos",
        ["Spine truncated"] = "Capítulos truncados",
        ["Preparing pictures. This may take a while."] = "Preparando imagens. Isso pode demorar.",
        ["No EPUB books found\nCopy EPUB files into the Books folder on your SD card."] = "Nenhum livro EPUB encontrado\nCopie arquivos EPUB para a pasta Books do seu cartão SD.",
        ["Refresh library"] = "Atualizar biblioteca",
        ["Section %d"] = "Seção %d",
        ["EPUB Reader"] = "Leitor de EPUB",
        ["No OPF in container.xml"] = "Sem OPF em container.xml",
        ["Missing manifest item"] = "Item do manifesto ausente",
        ["Failed to read chapter"] = "Falha ao ler o capítulo",
        ["Failed to parse chapter"] = "Falha ao analisar o capítulo",
        ["unavailable"] = "indisponível",
        ["This book is too large to open"] = "Este livro é grande demais para abrir",
        ["This book is damaged or not a valid EPUB"] = "Este livro está danificado ou não é um EPUB válido",
        ["This book is protected (DRM) and cannot be opened"] = "Este livro é protegido (DRM) e não pode ser aberto",
        ["Could not open this book"] = "Não foi possível abrir este livro",
        ["Add bookmark"] = "Adicionar marcador",
        ["Bookmarks"] = "Marcadores",
        ["Bookmark added"] = "Marcador adicionado",
        ["Bookmark added, oldest removed"] = "Marcador adicionado, o mais antigo foi removido",
        ["Bookmark deleted"] = "Marcador excluído",
        ["No bookmarks"] = "Sem marcadores",
        ["Delete bookmark"] = "Excluir marcador",
        ["Open the book first"] = "Abra o livro primeiro",
        ["Page %d"] = "Página %d",
        ["Could not save bookmark"] = "Não foi possível salvar o marcador",
        ["Could not delete bookmark"] = "Não foi possível excluir o marcador",
    },
    ru = {
        ["Opening book"] = "Открытие книги",
        ["Chapters"] = "Главы",
        ["Font size"] = "Размер шрифта",
        ["Background colour"] = "Цвет фона",
        ["Normal"] = "Обычный",
        ["Extra large"] = "Очень большой",
        ["Theme"] = "Тема",
        ["Sepia"] = "Сепия",
        ["White"] = "Белый",
        ["Dark"] = "Тёмный",
        ["Black"] = "Чёрный",
        ["Nothing to read"] = "Нечего читать",
        ["End of book"] = "Конец книги",
        ["Empty spine"] = "Нет глав",
        ["Spine truncated"] = "Список глав обрезан",
        ["Preparing pictures. This may take a while."] = "Подготовка изображений. Это может занять время.",
        ["No EPUB books found\nCopy EPUB files into the Books folder on your SD card."] = "Книги EPUB не найдены\nСкопируйте файлы EPUB в папку Books на SD-карте.",
        ["Refresh library"] = "Обновить библиотеку",
        ["Section %d"] = "Раздел %d",
        ["EPUB Reader"] = "Читалка EPUB",
        ["No OPF in container.xml"] = "В container.xml нет OPF",
        ["Missing manifest item"] = "Отсутствует элемент манифеста",
        ["Failed to read chapter"] = "Не удалось прочитать главу",
        ["Failed to parse chapter"] = "Не удалось разобрать главу",
        ["unavailable"] = "недоступно",
        ["This book is too large to open"] = "Эта книга слишком большая, чтобы её открыть",
        ["This book is damaged or not a valid EPUB"] = "Эта книга повреждена или не является корректным EPUB",
        ["This book is protected (DRM) and cannot be opened"] = "Эта книга защищена (DRM) и не может быть открыта",
        ["Could not open this book"] = "Не удалось открыть эту книгу",
        ["Add bookmark"] = "Добавить закладку",
        ["Bookmarks"] = "Закладки",
        ["Bookmark added"] = "Закладка добавлена",
        ["Bookmark added, oldest removed"] = "Закладка добавлена, самая старая удалена",
        ["Bookmark deleted"] = "Закладка удалена",
        ["No bookmarks"] = "Нет закладок",
        ["Delete bookmark"] = "Удалить закладку",
        ["Open the book first"] = "Сначала откройте книгу",
        ["Page %d"] = "Страница %d",
        ["Could not save bookmark"] = "Не удалось сохранить закладку",
        ["Could not delete bookmark"] = "Не удалось удалить закладку",
    },
    uk = {
        ["Opening book"] = "Відкриття книги",
        ["Chapters"] = "Розділи",
        ["Font size"] = "Розмір шрифту",
        ["Background colour"] = "Колір тла",
        ["Normal"] = "Звичайний",
        ["Extra large"] = "Дуже великий",
        ["Theme"] = "Тема",
        ["Sepia"] = "Сепія",
        ["White"] = "Білий",
        ["Dark"] = "Темний",
        ["Black"] = "Чорний",
        ["Nothing to read"] = "Нічого читати",
        ["End of book"] = "Кінець книги",
        ["Empty spine"] = "Немає розділів",
        ["Spine truncated"] = "Список розділів обрізано",
        ["Preparing pictures. This may take a while."] = "Підготовка зображень. Це може зайняти час.",
        ["No EPUB books found\nCopy EPUB files into the Books folder on your SD card."] = "Книги EPUB не знайдено\nСкопіюйте файли EPUB до теки Books на SD-карті.",
        ["Refresh library"] = "Оновити бібліотеку",
        ["Section %d"] = "Розділ %d",
        ["EPUB Reader"] = "Читалка EPUB",
        ["No OPF in container.xml"] = "У container.xml немає OPF",
        ["Missing manifest item"] = "Відсутній елемент маніфесту",
        ["Failed to read chapter"] = "Не вдалося прочитати розділ",
        ["Failed to parse chapter"] = "Не вдалося розібрати розділ",
        ["unavailable"] = "недоступно",
        ["This book is too large to open"] = "Ця книга завелика, щоб її відкрити",
        ["This book is damaged or not a valid EPUB"] = "Ця книга пошкоджена або не є коректним EPUB",
        ["This book is protected (DRM) and cannot be opened"] = "Ця книга захищена (DRM) і не може бути відкрита",
        ["Could not open this book"] = "Не вдалося відкрити цю книгу",
        ["Add bookmark"] = "Додати закладку",
        ["Bookmarks"] = "Закладки",
        ["Bookmark added"] = "Закладку додано",
        ["Bookmark added, oldest removed"] = "Закладку додано, найстарішу видалено",
        ["Bookmark deleted"] = "Закладку видалено",
        ["No bookmarks"] = "Немає закладок",
        ["Delete bookmark"] = "Видалити закладку",
        ["Open the book first"] = "Спочатку відкрийте книгу",
        ["Page %d"] = "Сторінка %d",
        ["Could not save bookmark"] = "Не вдалося зберегти закладку",
        ["Could not delete bookmark"] = "Не вдалося видалити закладку",
    },
    vi = {
        ["Opening book"] = "Đang mở sách",
        ["Chapters"] = "Chương",
        ["Font size"] = "Cỡ chữ",
        ["Background colour"] = "Màu nền",
        ["Normal"] = "Bình thường",
        ["Extra large"] = "Rất lớn",
        ["Theme"] = "Giao diện",
        ["Sepia"] = "Nâu đỏ",
        ["White"] = "Trắng",
        ["Dark"] = "Tối",
        ["Black"] = "Đen",
        ["Nothing to read"] = "Không có gì để đọc",
        ["End of book"] = "Hết sách",
        ["Empty spine"] = "Không có chương",
        ["Spine truncated"] = "Danh sách chương bị cắt bớt",
        ["Preparing pictures. This may take a while."] = "Đang chuẩn bị hình ảnh. Việc này có thể mất một lúc.",
        ["No EPUB books found\nCopy EPUB files into the Books folder on your SD card."] = "Không tìm thấy sách EPUB\nHãy chép tệp EPUB vào thư mục Books trên thẻ SD.",
        ["Refresh library"] = "Làm mới thư viện",
        ["Section %d"] = "Phần %d",
        ["EPUB Reader"] = "Trình đọc EPUB",
        ["No OPF in container.xml"] = "container.xml không có OPF",
        ["Missing manifest item"] = "Thiếu mục trong manifest",
        ["Failed to read chapter"] = "Không đọc được chương",
        ["Failed to parse chapter"] = "Không phân tích được chương",
        ["unavailable"] = "không khả dụng",
        ["This book is too large to open"] = "Sách này quá lớn để mở",
        ["This book is damaged or not a valid EPUB"] = "Sách này bị hỏng hoặc không phải EPUB hợp lệ",
        ["This book is protected (DRM) and cannot be opened"] = "Sách này được bảo vệ (DRM) nên không thể mở",
        ["Could not open this book"] = "Không mở được sách này",
        ["Add bookmark"] = "Thêm dấu trang",
        ["Bookmarks"] = "Dấu trang",
        ["Bookmark added"] = "Đã thêm dấu trang",
        ["Bookmark added, oldest removed"] = "Đã thêm dấu trang, đã xóa dấu trang cũ nhất",
        ["Bookmark deleted"] = "Đã xóa dấu trang",
        ["No bookmarks"] = "Không có dấu trang",
        ["Delete bookmark"] = "Xóa dấu trang",
        ["Open the book first"] = "Hãy mở sách trước",
        ["Page %d"] = "Trang %d",
        ["Could not save bookmark"] = "Không thể lưu dấu trang",
        ["Could not delete bookmark"] = "Không thể xóa dấu trang",
    },
    zh_CN = {
        ["Opening book"] = "正在打开图书",
        ["Chapters"] = "章节",
        ["Font size"] = "字体大小",
        ["Background colour"] = "背景颜色",
        ["Normal"] = "正常",
        ["Extra large"] = "特大",
        ["Theme"] = "主题",
        ["Sepia"] = "棕褐色",
        ["White"] = "白色",
        ["Dark"] = "深色",
        ["Black"] = "黑色",
        ["Nothing to read"] = "没有可读内容",
        ["End of book"] = "全书完",
        ["Empty spine"] = "没有章节",
        ["Spine truncated"] = "章节已截断",
        ["Preparing pictures. This may take a while."] = "正在准备图片。这可能需要一些时间。",
        ["No EPUB books found\nCopy EPUB files into the Books folder on your SD card."] = "未找到 EPUB 图书\n请将 EPUB 文件复制到 SD 卡的 Books 文件夹。",
        ["Refresh library"] = "刷新书库",
        ["Section %d"] = "第 %d 节",
        ["EPUB Reader"] = "EPUB 阅读器",
        ["No OPF in container.xml"] = "container.xml 中没有 OPF",
        ["Missing manifest item"] = "缺少清单项",
        ["Failed to read chapter"] = "无法读取章节",
        ["Failed to parse chapter"] = "无法解析章节",
        ["unavailable"] = "不可用",
        ["This book is too large to open"] = "这本书太大,无法打开",
        ["This book is damaged or not a valid EPUB"] = "这本书已损坏或不是有效的 EPUB",
        ["This book is protected (DRM) and cannot be opened"] = "这本书受保护(DRM),无法打开",
        ["Could not open this book"] = "无法打开这本书",
        ["Add bookmark"] = "添加书签",
        ["Bookmarks"] = "书签",
        ["Bookmark added"] = "已添加书签",
        ["Bookmark added, oldest removed"] = "已添加书签，最早的书签已移除",
        ["Bookmark deleted"] = "书签已删除",
        ["No bookmarks"] = "没有书签",
        ["Delete bookmark"] = "删除书签",
        ["Open the book first"] = "请先打开这本书",
        ["Page %d"] = "第 %d 页",
        ["Could not save bookmark"] = "无法保存书签",
        ["Could not delete bookmark"] = "无法删除书签",
    },
}
local function tr(s)
    return plugin.tr(s, T)
end

local find, byte = string.find, string.byte

-- EPUB reader for unencrypted books stored under <SD card>/Books.
-- Scans Books and immediate subfolders, parses container.xml and the OPF,
-- converts chapters to text blocks, and opens paged text reading straight
-- at the saved position, continuing across chapters. A long press on a book
-- offers its table of contents, bookmarks, font size and background colour.

-- Last slash, forward only. Lua's pattern matcher backtracks on [^/]+$.
local function basename(path)
    local slash = string.byte("/")
    local last = 0
    local n = #path
    for i = 1, n do
        if path:byte(i) == slash then
            last = i
        end
    end
    if last == 0 or last == n then
        return path
    end
    return path:sub(last + 1)
end

local function percent_decode(s)
    if not s then
        return ""
    end
    return (s:gsub("%%(%x%x)", function(hex)
        return string.char(tonumber(hex, 16))
    end))
end

local function clip_text(s, max_bytes)
    if not s or #s <= max_bytes then
        return s or ""
    end
    -- Cut on a character boundary: drop a character the cut splits.
    local clipped = s:sub(1, max_bytes)
    local after = s:byte(max_bytes + 1)
    if after >= 0x80 and after < 0xC0 then
        clipped = clipped:gsub("[\192-\255][\128-\191]*$", "")
    end
    return clipped
end

-- show_list copies a row into a 160-byte buffer, so a label holds 159 bytes.
-- Clip before the spine retains the label, or a slash-free href is kept
-- whole for every itemref.
local MAX_LABEL_BYTES = 159
local ICON_EPUB = plugin.sd_root() .. "/.plugin-assets/EpubReader/epub.png"

-- A chapter href names a ZIP entry. The container path, the document
-- directory, and the joined path share this limit. Reject a longer value
-- before it is copied; a repeated spine id or nav label would otherwise
-- keep a copy on every row.
local MAX_HREF_BYTES = 4096

-- Path before '#'. A long fragment is ignored; a path past MAX_HREF_BYTES
-- is rejected. The oversized check reads a short prefix, not the whole value.
local function take_href(href)
    if not href or href == "" then
        return ""
    end
    local hash
    if #href > MAX_HREF_BYTES then
        hash = href:sub(1, MAX_HREF_BYTES + 1):find("#", 1, true)
        if not hash then
            return ""
        end
    else
        hash = href:find("#", 1, true)
    end
    if not hash then
        return href
    end
    if hash == 1 then
        return ""
    end
    return href:sub(1, hash - 1)
end

-- True when resolve_href returns s unchanged: no escapes, leading or
-- doubled slashes, or "." and ".." segments.
local function is_plain_path(s)
    return s ~= ""
        and not find(s, "%", 1, true)
        and not find(s, "^/")
        and not find(s, "//", 1, true)
        and not find("/" .. s .. "/", "/%.%.?/")
end

local plain_dir, plain_dir_ok

local function resolve_href(opf_dir, href)
    href = take_href(href)
    if href == "" then
        return ""
    end
    -- Nearly every href is plain and the directory is the same one each time.
    if is_plain_path(href) then
        local dir = opf_dir or ""
        if dir ~= plain_dir then
            plain_dir, plain_dir_ok = dir, dir == "" or (is_plain_path(dir) and byte(dir, -1) ~= 47)
        end
        if plain_dir_ok then
            if dir ~= "" then
                if #dir + 1 + #href <= MAX_HREF_BYTES then
                    return dir .. "/" .. href
                end
            elseif #href <= MAX_HREF_BYTES then
                return href
            end
        end
    end
    href = percent_decode(href)
    local is_dir = (href:sub(-1) == "/")
    local absolute = (href:sub(1, 1) == "/")
    -- take_href never sees the document directory. Reject a long one
    -- before it is copied onto this relative href.
    if not absolute and opf_dir and #opf_dir > MAX_HREF_BYTES then
        return ""
    end

    local segments = {}
    local function add_segments(p)
        for seg in (p .. "/"):gmatch("([^/]*)/") do
            if seg == "" or seg == "." then
                -- drop
            elseif seg == ".." then
                if #segments > 0 then
                    segments[#segments] = nil
                end
            else
                segments[#segments + 1] = seg
            end
        end
    end

    if absolute then
        add_segments(href:sub(2))
    else
        if opf_dir and opf_dir ~= "" then
            add_segments(opf_dir)
        end
        add_segments(href)
    end

    -- Join only after the normalized length fits. table.concat would copy
    -- a path the limit already rejected.
    local result_len = 0
    for i = 1, #segments do
        result_len = result_len + #segments[i]
        if i > 1 then
            result_len = result_len + 1
        end
        if result_len > MAX_HREF_BYTES then
            return ""
        end
    end
    if is_dir and result_len > 0 and result_len + 1 > MAX_HREF_BYTES then
        return ""
    end

    local result = table.concat(segments, "/")
    if is_dir and result ~= "" then
        result = result .. "/"
    end
    return result
end

-- Cache a selected item's resolved path for later TOC and cover reads.
local function resolved_href(item, base_dir)
    if not item then
        return nil
    end
    local href = item.resolved
    if href == nil then
        href = resolve_href(base_dir, item.href)
        item.resolved = href
    end
    if href == "" then
        return nil
    end
    return href
end

-- Parsing a book of thousands of chapters takes longer than one plugin call
-- may run. Long loops count their steps and, every 64, call maybe_yield: once
-- the current slice (SLICE_SECONDS of os.clock) is used up it yields, so the
-- coroutine the work runs in (see step_job) goes on from the timer. Outside a
-- coroutine nothing ever yields.
local SLICE_SECONDS = 0.4
local slice_end = 0
local ticks = 0

local function maybe_yield()
    ticks = 0
    if os.clock() >= slice_end and coroutine.isyieldable() then
        coroutine.yield()
    end
end

local function tick()
    ticks = ticks + 1
    if ticks >= 64 then
        maybe_yield()
    end
end

-- Quoted '>' is attribute data, not the tag terminator. XML has no
-- backslash escapes, so a quote ends only at the same quote. One scan
-- for the next of '>', '"' or "'": separate suffix searches are quadratic.
local GT_OR_QUOTE = "[>\"']"

local function find_unquoted_gt(data, p)
    local n = #data
    while p <= n do
        tick()
        local i = data:find(GT_OR_QUOTE, p)
        if not i then
            return nil
        end
        local q = byte(data, i)
        if q == 62 then -- ">"
            return i
        end
        local close = find(data, q == 34 and '"' or "'", i + 1, true)
        if not close then
            return nil
        end
        p = close + 1
    end
    return nil
end

local function collapse_whitespace(s)
    if not s then
        return ""
    end
    -- Forward-only: a lazy "(.-)%s*$" is quadratic on long whitespace runs.
    local first = s:find("%S")
    if not first then
        return ""
    end
    return (s:match("^.*%S", first):gsub("%s+", " "))
end

local ENTITIES = { amp = "&", lt = "<", gt = ">", quot = '"', apos = "'", nbsp = "\194\160" }

-- Markup at lt that is not an element tag: a comment, CDATA section,
-- processing instruction or declaration. Returns the position after it and,
-- for CDATA, the content bounds. Returns false when it is never closed: any
-- later search would scan to the end again, so callers stop there. Returns
-- nil for an element start or end tag.
local function skip_special(data, lt)
    if data:sub(lt, lt + 3) == "<!--" then
        local close = data:find("-->", lt + 4, true)
        return close and (close + 3) or false
    elseif data:sub(lt, lt + 8) == "<![CDATA[" then
        local close = data:find("]]>", lt + 9, true)
        if not close then
            return false
        end
        return close + 3, lt + 9, close - 1
    end
    local c = data:sub(lt + 1, lt + 1)
    if c == "?" then
        local close = data:find("?>", lt + 2, true)
        return close and (close + 2) or false
    elseif c == "!" then
        local gt = find_unquoted_gt(data, lt + 2)
        return gt and (gt + 1) or false
    end
    return nil
end

-- One pass, so "&amp;lt;" stays "&lt;".
local function decode_chunk(s)
    return (
        s:gsub("&(#?%w+);", function(e)
            local named = ENTITIES[e]
            if named then
                return named
            end
            local cp
            if e:sub(1, 2):lower() == "#x" then
                cp = tonumber(e:sub(3), 16)
            elseif e:sub(1, 1) == "#" then
                cp = tonumber(e:sub(2), 10)
            end
            if cp and cp > 0 and cp <= 0x10FFFF and (cp < 0xD800 or cp > 0xDFFF) then
                return utf8.char(cp)
            end
            return nil
        end)
    )
end

-- A long text is decoded in pieces that each start at an "&", so no entity
-- is split and the work can yield between pieces.
local DECODE_CHUNK = 4096

local function decode_entities(s)
    if not s or not s:find("&", 1, true) then
        return s or ""
    end
    if #s <= DECODE_CHUNK then
        return decode_chunk(s)
    end
    local out, pos = {}, 1
    while pos <= #s do
        maybe_yield() -- a piece is thousands of steps: check the clock each time
        local stop = find(s, "&", pos + DECODE_CHUNK, true) or (#s + 1)
        out[#out + 1] = decode_chunk(s:sub(pos, stop - 1))
        pos = stop
    end
    return table.concat(out)
end

-- Text content of markup: tags and comments dropped, entities decoded,
-- CDATA kept literally (it is not entity-decoded).
local function markup_text(s)
    local parts = {}
    local p = 1
    local len = #s
    while p <= len do
        tick()
        local lt = s:find("<", p, true)
        if not lt then
            parts[#parts + 1] = decode_entities(s:sub(p))
            break
        end
        if lt > p then
            parts[#parts + 1] = decode_entities(s:sub(p, lt - 1))
        end
        -- Comments, CDATA and processing instructions end at their own
        -- terminator, not at a quote or a '>', so skip them before the
        -- quote-aware scan.
        local after, cdata_s, cdata_e = skip_special(s, lt)
        if after == false then
            break
        elseif after then
            if cdata_s then
                parts[#parts + 1] = s:sub(cdata_s, cdata_e)
            end
            p = after
        else
            local gt = find_unquoted_gt(s, lt + 1)
            if not gt then
                break
            end
            p = gt + 1
        end
    end
    return table.concat(parts)
end

-- XML requires quoted attribute values, so unquoted ones are ignored.
-- Forward-only, so a long run of name characters without "=" stays linear.
local function parse_attributes(s)
    local attrs = {}
    local p = 1
    while true do
        tick()
        local ns, ne = s:find("[%w_:%.%-]+", p)
        if not ns then
            break
        end
        p = ne + 1
        local _, eq = s:find("^%s*=%s*", p)
        if eq then
            p = eq + 1
            local q = s:sub(p, p)
            if q == '"' or q == "'" then
                local close = s:find(q, p + 1, true)
                if not close then
                    break
                end
                attrs[s:sub(ns, ne):lower()] = decode_entities(s:sub(p + 1, close - 1))
                p = close + 1
            end
        end
    end
    return attrs
end

local function has_property(props, wanted)
    if not props then
        return false
    end
    for word in props:gmatch("%S+") do
        tick()
        if word == wanted then
            return true
        end
    end
    return false
end

local function dir_of(path)
    return path:match("^(.*)/[^/]+$") or ""
end

-- Directory prepended to relative hrefs. A path past the href limit has
-- no usable directory: dir_of would copy it before every name below.
local function document_dir(path)
    if not path or #path > MAX_HREF_BYTES then
        return nil
    end
    return dir_of(path)
end

local function local_name_of(name)
    return name:match(":([^:]+)$") or name
end

-- Returns lt, gt, name, local_name of the next start tag at or after p, skipping
-- comments, CDATA, doctypes, processing instructions and end tags.
local function next_start_tag(data, p)
    local n = #data
    while p <= n do
        tick()
        local lt = find(data, "<", p, true)
        if not lt then
            return nil
        end
        -- Only "<!" and "<?" can start markup that is not a tag.
        local c = byte(data, lt + 1)
        local after
        if c == 33 or c == 63 then
            after = skip_special(data, lt)
        end
        if after == false then
            return nil
        elseif after then
            p = after
        else
            local gt = find_unquoted_gt(data, lt + 1)
            if not gt then
                return nil
            end
            p = gt + 1
            if c ~= 47 then -- "/"
                local name = data:match("^[%w_:%.%-]+", lt + 1)
                if name then
                    name = name:lower()
                    return lt, gt, name, local_name_of(name)
                end
            end
        end
    end
    return nil
end

-- Returns the start and end of the next end tag with this local name.
-- Comments, CDATA, processing instructions and quoted attribute values of
-- nested start tags are skipped, so an end tag inside them is ignored.
local function find_close(data, p, local_name)
    local n = #data
    while p <= n do
        tick()
        local lt = data:find("<", p, true)
        if not lt then
            return nil
        end
        local after = skip_special(data, lt)
        if after == false then
            return nil
        elseif after then
            p = after
        elseif data:sub(lt + 1, lt + 1) == "/" then
            local name = data:match("^[%w_:%.%-]+", lt + 2)
            if name and local_name_of(name:lower()) == local_name then
                return lt, data:find(">", lt + 2, true)
            end
            p = lt + 2
        elseif data:find("^[%a_:]", lt + 1) then
            -- A nested start tag: a quoted "</a>" in its attributes is data.
            local gt = find_unquoted_gt(data, lt + 1)
            if not gt then
                return nil
            end
            p = gt + 1
        else
            p = lt + 1
        end
    end
    return nil
end

-- Text of the element whose start tag ends at gt, and the position after it.
-- unclosed remembers names with no end tag left, so each is searched for once.
local function element_text(data, gt, local_name, unclosed)
    if data:sub(gt - 1, gt - 1) == "/" or unclosed[local_name] then
        return nil, gt + 1
    end
    local close_lt, close_gt = find_close(data, gt + 1, local_name)
    if not close_lt then
        unclosed[local_name] = true
        return nil, gt + 1
    end
    local text = collapse_whitespace(markup_text(data:sub(gt + 1, close_lt - 1)))
    return text, close_gt and (close_gt + 1) or (close_lt + 2)
end

-- titles holds one "" slot per spine chapter (see parse_book). Only those
-- are filled, so a table of contents with thousands of links retains at
-- most the bounded spine's worth of titles.
local function set_title(titles, key, text)
    if key and text and text ~= "" and titles[key] == "" then
        titles[key] = text
    end
end

-- Resolves a document's links to spine chapters without rebuilding its
-- directory per link. The directory is split once. A path is identified by
-- how many leading directory components it keeps plus its own remaining
-- tail, always taking the longest shared prefix, so every spelling of one
-- file ("../dir/a", "./a", "a") gets the same short key. Spine chapters are
-- keyed the same way up front, so a link costs only its own length and no
-- valid title is ever skipped.
local function new_title_resolver(base_dir, titles)
    local bsegs = {}
    for seg in (base_dir .. "/"):gmatch("([^/]*)/") do
        if seg ~= "" then
            bsegs[#bsegs + 1] = seg
        end
    end
    local nb = #bsegs
    local bnorm = table.concat(bsegs, "/")

    local ids = {}
    for href in pairs(titles) do
        tick()
        local k, rest = 0, href
        if nb > 0 and href:sub(1, #bnorm + 1) == bnorm .. "/" then
            k, rest = nb, href:sub(#bnorm + 2)
        else
            local pos = 1
            while k < nb do
                local seg = bsegs[k + 1]
                local stop = pos + #seg
                if href:sub(pos, stop - 1) ~= seg or href:sub(stop, stop) ~= "/" then
                    break
                end
                k, pos = k + 1, stop + 1
            end
            rest = href:sub(pos)
        end
        ids[k .. "\0" .. rest] = href
    end

    return function(href)
        local path = take_href(href)
        if path == "" then
            return nil
        end
        path = percent_decode(path)
        if path:sub(-1) == "/" then
            return nil -- a directory, not a chapter file
        end
        local absolute = path:sub(1, 1) == "/"
        local up, hs = 0, {}
        for seg in (path .. "/"):gmatch("([^/]*)/") do
            if seg == "" or seg == "." then
                -- drop
            elseif seg == ".." then
                if #hs > 0 then
                    hs[#hs] = nil
                else
                    up = up + 1
                end
            else
                hs[#hs + 1] = seg
            end
        end
        local k = 0
        if not absolute then
            k = nb - up
            if k < 0 then
                k = 0
            end
        end
        local i = 1
        while i <= #hs and k < nb and hs[i] == bsegs[k + 1] do
            k, i = k + 1, i + 1
        end
        return ids[k .. "\0" .. table.concat(hs, "/", i)]
    end
end

local function scan_epub_files()
    local root = plugin.sd_root() .. "/Books"
    local paths = {}
    local function add(dir, name)
        if #paths < 200 and name:lower():sub(-5) == ".epub" then
            paths[#paths + 1] = dir .. "/" .. name
        end
    end
    for _, e in ipairs(plugin.list_dir(root)) do
        if not e.dir then
            add(root, e.name)
        else
            local sub = root .. "/" .. e.name
            for _, se in ipairs(plugin.list_dir(sub)) do
                if not se.dir then
                    add(sub, se.name)
                end
            end
        end
    end
    table.sort(paths)
    return paths
end

local function find_opf_path(container_xml)
    local p = 1
    while true do
        local lt, gt, _, lname = next_start_tag(container_xml, p)
        if not lt then
            return nil
        end
        p = gt + 1
        if lname == "rootfile" and gt - lt <= MAX_HREF_BYTES * 2 then
            -- Slice the tag only when full-path can still fit. A longer tag
            -- is rejected before the path is copied out of container.xml.
            local raw = parse_attributes(container_xml:sub(lt, gt))["full-path"]
            if raw and #raw <= MAX_HREF_BYTES then
                local val = percent_decode(raw)
                val = val:gsub("^/+", "")
                if val ~= "" then
                    return val
                end
            end
        end
    end
end

-- Spine and table of contents are capped to bound memory.
local MAX_SPINE = 10000
local MAX_OPF_ITEMS = 25000 -- manifest items plus spine itemrefs

-- The usual shape of a manifest item and a spine itemref, matched in one
-- call: plain quoted values (no entities, nested quotes or markup) in the
-- common attribute order. Anything else takes the general tag scan.
local FAST_ITEMREF = '^%s*<itemref idref="([^"&<>\']*)"%s*/?>'
local FAST_ITEM = '^%s*<item id="([^"&<>\']*)" href="([^"&<>\']*)" media%-type="([^"&<>\']*)"%s*/?>'
local FAST_ITEM_PROPS = '^%s*<item id="([^"&<>\']*)" href="([^"&<>\']*)" media%-type="([^"&<>\']*)"'
    .. ' properties="([^"&<>\']*)"%s*/?>'

local function parse_opf(opf, book_path, opf_dir)
    local unclosed = {}
    local dc_title, fallback_title, creator
    local manifest, images = {}, {}
    local spine = {}
    local item_count = 0
    local spine_truncated = false
    local ncx_item, nav_item
    local cover_meta_id, cover_property_item, cover_named_item

    local function add_item(id, raw_href, media_type, properties)
        if id and id ~= "" then
            local href = take_href(raw_href or "")
            local media = (media_type or ""):lower()
            manifest[id] = href
            if media == "application/x-dtbncx+xml" and not ncx_item then
                ncx_item = { href = href }
            end
            if has_property(properties, "nav") and not nav_item then
                nav_item = { href = href }
            end
            images[id] = media:find("^image/") and true or nil
            if images[id] then
                if has_property(properties, "cover-image") then
                    cover_property_item = cover_property_item or { href = href }
                elseif not cover_named_item
                    and (id:lower():find("cover", 1, true) or href:lower():find("cover", 1, true)) then
                    cover_named_item = { href = href }
                end
            end
        end
    end

    local function add_itemref(idref)
        if idref and idref ~= "" then
            if #spine < MAX_SPINE then
                spine[#spine + 1] = idref
            elseif not spine_truncated then
                plugin.show_toast(tr("Spine truncated"))
                spine_truncated = true
            end
        end
    end

    local p = 1
    while true do
        ticks = ticks + 1
        if ticks >= 64 then
            maybe_yield()
        end
        local s, e, a, b, c, d = find(opf, FAST_ITEMREF, p)
        local is_ref = s ~= nil
        if not s then
            s, e, a, b, c = find(opf, FAST_ITEM, p)
            if not s then
                s, e, a, b, c, d = find(opf, FAST_ITEM_PROPS, p)
            end
        end
        if s then
            item_count = item_count + 1
            if item_count > MAX_OPF_ITEMS then
                return nil, "entry_too_large"
            end
            if is_ref then
                add_itemref(a)
            else
                add_item(a, b, c, d)
            end
            p = e + 1
        else
            local lt, gt, name, lname = next_start_tag(opf, p)
            if not lt then
                break
            end
            p = gt + 1
            if lname == "item" or lname == "itemref" then
                item_count = item_count + 1
                if item_count > MAX_OPF_ITEMS then
                    return nil, "entry_too_large"
                end
            end
            if lname == "title" or lname == "creator" then
                local text
                text, p = element_text(opf, gt, lname, unclosed)
                if text and text ~= "" then
                    if name == "dc:title" then
                        dc_title = dc_title or text
                    elseif lname == "title" then
                        fallback_title = fallback_title or text
                    else
                        creator = creator or text
                    end
                end
            elseif lname == "item" then
                local attrs = parse_attributes(opf:sub(lt, gt))
                add_item(attrs["id"], attrs["href"], attrs["media-type"], attrs["properties"])
            elseif lname == "meta" then
                -- EPUB 2 names its cover image with <meta name="cover" content="id">.
                local attrs = parse_attributes(opf:sub(lt, gt))
                if attrs["name"] == "cover" and attrs["content"] and attrs["content"] ~= "" then
                    cover_meta_id = cover_meta_id or attrs["content"]
                end
            elseif lname == "itemref" then
                add_itemref(parse_attributes(opf:sub(lt, gt))["idref"])
            end
        end
    end

    local cover_item = cover_property_item
    if not cover_item and cover_meta_id then
        if images[cover_meta_id] then
            cover_item = { href = manifest[cover_meta_id] }
        end
    end

    -- Resolve each ID once, including repeated chapters with long paths.
    -- IDs and unused manifest entries are transient; false preserves missing slots.
    local resolved = {}
    for i = 1, #spine do
        ticks = ticks + 1
        if ticks >= 64 then
            maybe_yield()
        end
        local id = spine[i]
        local href = resolved[id]
        if href == nil then
            href = resolve_href(opf_dir, manifest[id] or "")
            if href == "" then
                href = false
            end
            resolved[id] = href
        end
        spine[i] = href
    end

    return {
        title = dc_title or fallback_title or basename(book_path),
        author = creator,
        spine = spine,
        ncx_item = ncx_item,
        nav_item = nav_item,
        cover_item = cover_item or cover_named_item,
    }
end

local MAX_TOC_ENTRIES = MAX_SPINE

-- Adds an entry that points into a spine chapter; links elsewhere are dropped.
-- frag is the link's #id, "" when it has none.
local function add_toc(book, resolve, src, text)
    local href = resolve(src)
    if not href or not text or text == "" then
        return
    end
    text = clip_text(text, MAX_LABEL_BYTES)
    set_title(book.titles, href, text)
    if #book.toc < MAX_TOC_ENTRIES then
        local hash = src:sub(1, MAX_HREF_BYTES + 1):find("#", 1, true)
        book.toc[#book.toc + 1] = {
            title = text,
            href = href,
            frag = hash and src:sub(hash + 1, hash + 128) or "",
        }
    end
end

-- NCX and nav hrefs are relative to their own document, not the OPF.
local function parse_ncx_toc(ncx, resolve, book)
    local unclosed = {}
    local pending
    local p = 1
    while true do
        tick()
        local lt, gt, _, lname = next_start_tag(ncx, p)
        if not lt then
            break
        end
        p = gt + 1
        if lname == "text" then
            local text
            text, p = element_text(ncx, gt, "text", unclosed)
            if text and text ~= "" then
                pending = text
            end
        elseif lname == "content" and pending then
            local src = parse_attributes(ncx:sub(lt, gt))["src"]
            if src then
                add_toc(book, resolve, src, pending)
                pending = nil
            end
        end
    end
end

local function parse_nav_toc(nav, resolve, book)
    -- Landmarks and page lists link into the book too: read only the toc nav.
    local p = 1
    while true do
        tick()
        local lt, gt, _, lname = next_start_tag(nav, p)
        if not lt then
            break
        end
        p = gt + 1
        if lname == "nav" and (parse_attributes(nav:sub(lt, gt))["epub:type"] or ""):find("toc", 1, true) then
            local close = find_close(nav, gt + 1, "nav")
            nav = nav:sub(gt + 1, close and close - 1 or #nav)
            break
        end
    end
    local unclosed = {}
    p = 1
    while true do
        tick()
        local lt, gt, _, lname = next_start_tag(nav, p)
        if not lt then
            break
        end
        p = gt + 1
        if lname == "a" then
            local href = parse_attributes(nav:sub(lt, gt))["href"]
            local text
            text, p = element_text(nav, gt, "a", unclosed)
            if href then
                add_toc(book, resolve, href, text)
            end
        end
    end
end

-- Larger tables of contents fall back to numbered chapters.
local MAX_TOC_LINKS = 3000

-- Occurrences of pattern in s, counted without parsing and only past limit:
-- more than that is all the caller needs to know. Patterns allow a namespace
-- prefix (opf:item) like the parser does.
local function count_matches(s, pattern, limit)
    local count = 0
    for _ in s:gmatch(pattern) do
        count = count + 1
        if count > limit then
            break
        end
    end
    return count
end

-- User text for a zip failure reason.
local function open_error_text(reason)
    if reason == "entry_too_large" then
        return tr("This book is too large to open")
    elseif reason == "corrupt" or reason == "not_found" or reason == "zip64_unsupported"
        or reason == "unsupported_method" or reason == "crc_mismatch" then
        return tr("This book is damaged or not a valid EPUB")
    elseif reason == "encrypted" then
        return tr("This book is protected (DRM) and cannot be opened")
    end
    return tr("Could not open this book")
end

-- Container and OPF only: title, author, resolved spine and cover.
-- quiet skips the error toasts (background cover preparation). Returns
-- nil and the reason on failure.
local function read_opf(book_path, quiet)
    -- Returns the raw reason (cover retries check it); the toast is readable.
    local function fail(reason, message)
        if not quiet then
            plugin.show_toast(message or open_error_text(reason))
        end
        return nil, reason
    end
    local container_data, err = plugin.zip_read(book_path, "META-INF/container.xml")
    if not container_data then
        return fail(err)
    end

    local opf_path = find_opf_path(container_data)
    if not opf_path then
        local message = tr("No OPF in container.xml")
        return fail(message, message)
    end

    local opf_bytes, opf_err = plugin.zip_read(book_path, opf_path)
    if not opf_bytes then
        return fail(opf_err)
    end
    local opf_dir = document_dir(opf_path)
    if opf_dir == nil then
        local message = tr("No OPF in container.xml")
        return fail(message, message)
    end
    local book, parse_err = parse_opf(opf_bytes, book_path, opf_dir)
    if not book then
        return fail(parse_err)
    end
    book.opf_dir = opf_dir
    return book
end

-- Decode failures worth another try: the decoder or its memory was taken by
-- the player's own artwork.
local function is_temporary(err)
    return err == "busy" or err == "nomem"
end

-- The last book read, so the chapter list only adds the table of contents.
local book_memo = { path = nil, book = nil }

-- Reuse the compact OPF data when opening chapters or their list.
local function parse_book(book_path)
    if book_memo.path == book_path then
        return book_memo.book
    end
    book_memo.path, book_memo.book = nil, nil
    local book = read_opf(book_path)
    if not book then
        return nil
    end

    -- titles holds the first table of contents title of each spine chapter,
    -- toc every entry in order, spine_of the first spine index of a chapter.
    local titles, spine_of = {}, {}
    for i, href in ipairs(book.spine) do
        tick()
        if href then
            titles[href] = ""
            spine_of[href] = spine_of[href] or i
        end
    end
    book.titles = titles
    book.toc = {}
    book.spine_of = spine_of
    book_memo.path, book_memo.book = book_path, book
    return book
end

-- The book with its table of contents, which is parsed once. A read that
-- may work later (or a call cut short) leaves it to be parsed again.
local function parse_book_toc(book_path)
    local book = parse_book(book_path)
    if not book or book.toc_read then
        return book
    end
    -- Built apart and set when complete: another step may read or parse the
    -- same book while this one waits for its next slice.
    local draft = { toc = {}, titles = {} }
    for href in pairs(book.titles) do
        tick()
        draft.titles[href] = ""
    end
    local retry = false

    local function read_toc(item, parse, link_pattern)
        local path = resolved_href(item, book.opf_dir)
        local data, err = nil, nil
        if path then
            data, err = plugin.zip_read(book_path, path)
        end
        retry = retry or is_temporary(err) or err == "io_error"
        if data and count_matches(data, link_pattern, MAX_TOC_LINKS) > MAX_TOC_LINKS then
            data = nil -- chapters are listed by number instead
        end
        local dir = data and document_dir(path)
        if dir then
            parse(data, new_title_resolver(dir, draft.titles), draft)
        end
    end
    if book.ncx_item then
        read_toc(book.ncx_item, parse_ncx_toc, "<[%w_%.%-]*:?navPoint")
    end
    if #draft.toc == 0 and book.nav_item then
        read_toc(book.nav_item, parse_nav_toc, "<[%w_%.%-]*:?a[%s>]")
    end
    if not (retry and book.toc_read) then -- a failed read never replaces a complete one
        book.toc, book.titles, book.toc_read = draft.toc, draft.titles, not retry
    end
    return book
end

-- Keys are hashed because storage keys are capped at 128 bytes.
local MAX_BOOKMARKS = 64

local function to_int(n)
    n = tonumber(n)
    return n and math.tointeger(n) or nil
end

local function sanitize_line(s)
    if not s or s == "" then
        return ""
    end
    return clip_text(collapse_whitespace(s), MAX_LABEL_BYTES)
end

local function pos_key(book_path)
    return "pos:" .. plugin.md5(book_path)
end

-- Reads both the legacy "index\noffset" format and the extended format with
-- page and displayed chapter title on lines 3 and 4.
local function load_pos(book_path)
    local pos_str = plugin.storage.get(pos_key(book_path))
    if not pos_str then
        return nil, nil, nil, nil
    end
    local idx_s, off_s, rest = pos_str:match("^(%d+)\n(%d+)(.*)$")
    local index = tonumber(idx_s)
    local offset = tonumber(off_s)
    if not index or not offset then
        return nil, nil, nil, nil
    end
    local page, chapter
    if rest and rest ~= "" then
        local page_s, title_s = rest:match("^\n(%d*)\n(.*)$")
        page = tonumber(page_s)
        if page and page < 1 then
            page = nil
        end
        if title_s and title_s ~= "" then
            chapter = title_s
        end
    end
    return index, offset, page, chapter
end

local function save_pos(book_path, index, byte_offset, page, chapter_title)
    local idx = to_int(index)
    if not idx or idx < 1 then
        return
    end
    local off = to_int(byte_offset)
    if not off or off < 0 then
        off = 0
    end
    local p = to_int(page)
    local p_str = (p and p >= 1) and tostring(p) or ""
    local c_str = sanitize_line(chapter_title)
    plugin.storage.set(
        pos_key(book_path),
        tostring(idx) .. "\n" .. tostring(off) .. "\n" .. p_str .. "\n" .. c_str
    )
end

local function bookmarks_key(book_path)
    return "bm:" .. plugin.md5(book_path)
end

-- Stored newest first, one line per bookmark: index\toffset\tpage\tchapter.
local function load_bookmarks(book_path)
    local raw, err = plugin.storage.get(bookmarks_key(book_path))
    if err then
        return nil, err
    end
    local list = {}
    if not raw or raw == "" then
        return list
    end
    for line in (raw .. "\n"):gmatch("([^\n]*)\n") do
        if line ~= "" then
            local idx_s, off_s, page_s, chapter = line:match("^(%d+)\t(%d+)\t(%d*)\t(.*)$")
            local index = tonumber(idx_s)
            local offset = tonumber(off_s)
            if index and index >= 1 and offset and offset >= 0 then
                local page = tonumber(page_s)
                if page and page < 1 then
                    page = nil
                end
                list[#list + 1] = {
                    index = index,
                    offset = offset,
                    page = page,
                    chapter = chapter or "",
                }
            end
        end
    end
    return list
end

local function save_bookmarks(book_path, list)
    local key = bookmarks_key(book_path)
    if #list == 0 then
        return plugin.storage.delete(key)
    end
    local lines = {}
    for i = 1, #list do
        local bm = list[i]
        local p = to_int(bm.page)
        local p_str = (p and p >= 1) and tostring(p) or ""
        local c_str = sanitize_line(bm.chapter)
        lines[i] = tostring(bm.index) .. "\t" .. tostring(bm.offset or 0) .. "\t" .. p_str .. "\t" .. c_str
    end
    return plugin.storage.set(key, table.concat(lines, "\n"))
end

-- The chapter part is clipped, never the page suffix. Rows without wrap
-- hold 159 bytes.
local function bookmark_label(bm, max_bytes)
    local chapter = bm.chapter
    if not chapter or chapter == "" then
        chapter = string.format(tr("Section %d"), bm.index)
    end
    local suffix = bm.page and (" - " .. string.format(tr("Page %d"), bm.page)) or ""
    return clip_text(chapter, math.max(0, max_bytes - #suffix)) .. suffix
end

local function chapter_href(book, index)
    return book.spine[index] or nil
end

-- Covers and chapter pictures are scaled once into LVGL images under
-- .plugins/.epub_cache and reused. The firmware prepares one image at a
-- time for all plugins, so jobs wait in a queue here; chapter pictures go
-- first. A timer runs only while jobs wait.
local CACHE_DIR = plugin.sd_root() .. "/.plugins/.epub_cache"
local COVER_W, COVER_H = 180, 270
local PAGE_W, PAGE_H = 448, 640
local MAX_CHAPTER_IMAGES = 64

local function file_exists(path)
    local f = io.open(path, "rb")
    if f then
        f:close()
        return true
    end
    return false
end

local cache_ready = false
local function ensure_cache()
    if not cache_ready then
        cache_ready = plugin.mkdir(CACHE_DIR) and true or false
    end
    return cache_ready
end

local function cover_file(book_path)
    return CACHE_DIR .. "/" .. plugin.md5(book_path) .. ".cover.bin"
end

local function cached_book_details(book_path)
    local stored = plugin.storage.get("title:" .. plugin.md5(book_path))
    local title, author
    if stored then title, author = stored:match("^([^\n]*)\n(.*)$") end
    if not title then title = stored end
    return title, author or "", stored and stored:find("\n", 1, true) ~= nil
end

local function picture_file(book_path, entry)
    return CACHE_DIR .. "/" .. plugin.md5(book_path .. "\n" .. entry) .. ".bin"
end

local jobs, job_running, job_timer = {}, false, nil
local jobs_held = false -- after a busy decoder, wait for the next tick
local run_jobs

local MAX_ATTEMPTS = 5

local function ensure_timer()
    if #jobs > 0 and not job_timer then
        job_timer = plugin.set_interval(1, function()
            jobs_held = false
            run_jobs(true)
        end)
    end
end

local function stop_timer_if_idle()
    if job_timer and #jobs == 0 and not job_running then
        plugin.clear_interval(job_timer)
        job_timer = nil
    end
end

-- job = { book, entry, dest, w, h, done(path_or_nil, err) } or { prep = fn,
-- gone = fn, done = fn, quiet }. Preparation steps may parse a book, so they
-- run in a coroutine, one slice per timer tick or image callback (see
-- step_job); gone() true drops a step that is no longer wanted, done(ok) tells
-- how it ended, and an error shows a message unless quiet.
local function queue_job(job, urgent)
    table.insert(jobs, urgent and 1 or (#jobs + 1), job)
    run_jobs(false)
    ensure_timer()
end

local function retry_later(job)
    job.attempts = (job.attempts or 1) + 1
    table.insert(jobs, 1, job)
    jobs_held = true
    ensure_timer()
end

-- Runs one slice of a preparation step. A step that is not finished goes
-- back to the front of the queue for the next tick. Returns whether it is.
local function step_job(job)
    job.co = job.co or coroutine.create(job.prep)
    slice_end = os.clock() + SLICE_SECONDS
    local ok = coroutine.resume(job.co)
    if coroutine.status(job.co) == "dead" then
        if not ok and not job.quiet then
            plugin.show_toast(open_error_text())
        end
        if job.done then
            job.done(ok)
        end
        return false
    end
    table.insert(jobs, 1, job)
    ensure_timer()
    return true
end

run_jobs = function(allow_prep)
    while not job_running and not jobs_held and #jobs > 0 do
        local job = jobs[1]
        if job.prep then
            if job.gone and job.gone() then
                table.remove(jobs, 1)
                if job.done then
                    job.done(true)
                end
            elseif not allow_prep then
                break
            else
                allow_prep = false
                table.remove(jobs, 1)
                step_job(job)
            end
        elseif file_exists(job.dest) then
            table.remove(jobs, 1)
            job.done(job.dest)
        else
            local called, ok, err = pcall(
                plugin.zip_image_async,
                job.book,
                job.entry,
                job.dest,
                job.w,
                job.h,
                function(path, reason)
                    job_running = false
                    if not path and is_temporary(reason) and (job.attempts or 1) < MAX_ATTEMPTS then
                        retry_later(job)
                    else
                        job.done(path, reason)
                    end
                    run_jobs(true)
                end
            )
            if called and ok then
                table.remove(jobs, 1)
                job_running = true
            elseif called and err == "busy" then
                break -- another plugin's image; the timer retries
            else
                table.remove(jobs, 1)
                job.done(nil, called and err or "failed")
            end
        end
    end
    stop_timer_if_idle()
end

-- Background: read a book's title and cover once; the grid shows them the
-- next time it opens.
local covers_queued = {}

local function queue_cover(book_path)
    local key = plugin.md5(book_path)
    if covers_queued[key] then
        return
    end
    covers_queued[key] = true
    queue_job({
        book_path = book_path,
        quiet = true,
        done = function(ok)
            if not ok then -- a failure in the parser: do not try this book again
                plugin.storage.set("nocover:" .. key, "1")
                covers_queued[key] = nil
            end
        end,
        prep = function()
            local book, err = read_opf(book_path, true)
            if not book then
                if not is_temporary(err) and err ~= "io_error" then
                    plugin.storage.set("nocover:" .. key, "1")
                end
                covers_queued[key] = nil
                return
            end
            -- Older releases stored only the title. Keep that cached title
            -- authoritative while appending author metadata in the same key.
            local cached_title, cached_author = cached_book_details(book_path)
            local title = cached_title and cached_title ~= "" and cached_title or book.title
            local author = cached_author ~= "" and cached_author or (book.author or "")
            plugin.storage.set("title:" .. key, clip_text(title, MAX_LABEL_BYTES) .. "\n" .. clip_text(author, MAX_LABEL_BYTES))
            local entry = book.cover_item and resolved_href(book.cover_item, book.opf_dir)
            if not entry then
                plugin.storage.set("nocover:" .. key, "1")
                covers_queued[key] = nil
                return
            end
            queue_job({
                book = book_path,
                entry = entry,
                dest = cover_file(book_path),
                w = COVER_W,
                h = COVER_H,
                done = function(path, err)
                    if not path and not is_temporary(err) then
                        plugin.storage.set("nocover:" .. key, "1")
                    end
                    covers_queued[key] = nil -- a temporary failure tries again next time
                end,
            }, true)
        end,
    })
end

-- What the reader asked for last (open a book at a spot, its chapters, a
-- bookmark). It runs as a preparation step, so a book that takes more than
-- one slice to read goes on from the timer. Asking for the same again from the
-- same screen while it is still wanted does nothing; asking for anything
-- else (another spot included), or leaving the screen it was asked from
-- (origin, a list handle), drops it. Accepting a request also drops chapters
-- and pictures still pending from an earlier one.
local current_action = nil
local chapter_generation = 0 -- bumped to drop chapters and pictures still pending

local function run_action(book_path, kind, origin, fn, spot)
    local key = kind .. "\0" .. book_path .. "\0" .. (spot or "")
    local act = { key = key, origin = origin }
    act.gone = function()
        return current_action ~= act or (origin ~= nil and not plugin.is_list_showing(origin))
    end
    local old = current_action
    if old and old.key == key and old.origin == origin and not old.gone() then
        return
    end
    current_action = act
    chapter_generation = chapter_generation + 1
    -- Only one parse of a book at a time: a cover step part way through this
    -- book starts over after the action.
    for i = #jobs, 1, -1 do
        local other = jobs[i]
        if other.book_path == book_path and other.co then
            table.remove(jobs, i)
            covers_queued[plugin.md5(book_path)] = nil
            queue_cover(book_path)
        end
    end
    local pending = step_job({
        prep = fn,
        gone = act.gone,
        done = function()
            if current_action == act then
                current_action = nil
            end
        end,
    })
    if pending then
        plugin.show_toast(tr("Opening book"))
    end
end

-- Reading style, shared by all books and kept in plugin.storage. Normal
-- keeps the player's default size, Theme its default colors.
local FONT_NAMES = { "Small", "Normal", "Large", "Extra large" }
local FONT_SIZES = { "small", false, "medium", "large" }
local BACKGROUNDS = {
    { name = "Theme" },
    { name = "White", background = 0xFAFAF7, text = 0x1A1A1A },
    { name = "Sepia", background = 0xF4ECD8, text = 0x5B4636 },
    { name = "Dark", background = 0x2B2B2B, text = 0xD8D8D8 },
    { name = "Black", background = 0x000000, text = 0xC8C8C8 },
    { name = "Custom" },
}
local CUSTOM = #BACKGROUNDS

local function stored_index(key, count, default)
    local n = math.tointeger(tonumber(plugin.storage.get(key) or ""))
    if n and n >= 1 and n <= count then
        return n
    end
    return default
end

-- A custom background gets dark or light text, whichever reads better.
local function custom_text_color(color)
    local r, g, b = color // 65536, color // 256 % 256, color % 256
    return (r * 299 + g * 587 + b * 114) > 140000 and 0x1A1A1A or 0xE0E0E0
end

-- Returns the text_size and colors options (nil for the defaults).
local function reading_style()
    local size = FONT_SIZES[stored_index("font", #FONT_NAMES, 2)] or nil
    local choice = stored_index("bg", CUSTOM, 1)
    local bg = BACKGROUNDS[choice]
    if bg.background then
        return size, { background = bg.background, text = bg.text }
    end
    local custom = choice == CUSTOM and math.tointeger(tonumber(plugin.storage.get("bg_custom") or ""))
    if custom and custom >= 0 and custom <= 0xFFFFFF then
        return size, { background = custom, text = custom_text_color(custom) }
    end
    return size, nil
end

-- Blocks of one spine item. Returns nil, nil and the reason on failure.
local function read_blocks(book_path, book, index)
    local href = chapter_href(book, index)
    if not href then
        return nil, nil, tr("Missing manifest item")
    end
    local chapter_bytes, err = plugin.zip_read(book_path, href)
    if not chapter_bytes then
        return nil, nil, err or tr("Failed to read chapter")
    end
    local blocks, b_err = plugin.html_to_blocks(chapter_bytes)
    if not blocks then
        return nil, nil, b_err or tr("Failed to parse chapter")
    end
    return blocks, href
end

-- Whether the blocks hold any text, and whether they hold a picture.
local function block_content(blocks)
    local text, pic = false, false
    for i = 1, #blocks do
        local b = blocks[i]
        if b.kind == "img" then
            pic = true
        elseif (b.kind == "h" or b.kind == "p") and b.text and b.text ~= "" then
            text = true
        end
    end
    return text, pic
end

-- First spine item from index on, in direction step, with text or a picture.
-- Returns content, the last error, or a continuation index after a short batch.
local function find_chapter(book_path, book, index, step)
    local last_err
    local remaining = 8
    while index >= 1 and index <= #book.spine do
        if remaining == 0 then
            return nil, last_err, nil, index
        end
        remaining = remaining - 1
        local blocks, href, err = read_blocks(book_path, book, index)
        if blocks then
            local text, pic = block_content(blocks)
            if text or pic then
                return index, blocks, href
            end
        else
            last_err = err
        end
        index = index + step
    end
    return nil, last_err
end

-- Heading comparison ignores case and whitespace.
local function fold(s)
    return (s:lower():gsub("%s+", ""):gsub("\194\160", ""))
end

local LAST_PAGE = 9999 -- the view lands on its last page

-- The first non-empty heading of a chapter, clipped for a list row or title.
local function first_heading(blocks)
    for _, b in ipairs(blocks) do
        if b.kind == "h" and b.text and b.text ~= "" then
            return clip_text(b.text, MAX_LABEL_BYTES)
        end
    end
end

-- Opens spine item index, or the next one with content in direction step.
-- start = { offset = bytes } or { page = n } or { title = heading text },
-- or nil for the first page. ctx = { list = handle of the screen it was
-- opened from } or { replace = true } to swap the content of the open view.
local function open_chapter(book_path, book, index, step, start, ctx, pending)
    if not pending then
        chapter_generation = chapter_generation + 1
    end
    local generation = chapter_generation
    local found, blocks, href, next_index = find_chapter(book_path, book, index, step)
    if next_index then
        if not pending then
            plugin.show_toast(tr("Opening book"))
        end
        local last_err = blocks or (pending and pending.err)
        queue_job({ prep = function()
            if generation ~= chapter_generation then
                return
            end
            if not ctx.replace and not (ctx.list and plugin.is_list_showing(ctx.list)) then
                return
            end
            open_chapter(book_path, book, next_index, step,
                start and not start.offset and start or nil, ctx, { err = last_err })
        end }, true)
        return
    end
    blocks = blocks or (pending and pending.err)
    if not found then
        if not ctx.replace then
            plugin.show_toast(blocks or tr("Nothing to read"))
        elseif step > 0 then
            plugin.show_toast(tr("End of book"))
        end
        return
    end
    if found ~= index and start and start.offset then
        start = nil -- the saved spot belongs to a chapter that was skipped
    end
    index = found

    -- Pictures, in order of first use, up to what the text view accepts.
    local chapter_dir = dir_of(href)
    local entries, entry_index = {}, {}
    for i = 1, #blocks do
        local b = blocks[i]
        if b.kind == "img" and b.text and b.text ~= "" and #entries < MAX_CHAPTER_IMAGES then
            local entry = resolve_href(chapter_dir, b.text)
            if entry ~= "" and not entry_index[entry] then
                entries[#entries + 1] = entry
                entry_index[entry] = #entries
            end
        end
    end

    local ready = {}
    local deferred = false

    local function show()
        if generation ~= chapter_generation then
            return -- another chapter or book was opened meanwhile
        end
        if deferred and not ctx.replace and not (ctx.list and plugin.is_list_showing(ctx.list)) then
            return -- the user left the screen the chapter was opened from
        end
        local images, marker_of = {}, {}
        for i, entry in ipairs(entries) do
            if ready[i] then
                images[#images + 1] = ready[i]
                marker_of[entry] = #images - 1
            end
        end
        local pieces, size = {}, 0
        local function add(s)
            pieces[#pieces + 1] = s
            size = size + #s
        end
        local offset = start and start.offset
        local heading = start and start.title and fold(start.title)
        for i = 1, #blocks do
            local b = blocks[i]
            if b.kind == "h" or b.kind == "p" then
                if heading and b.kind == "h" and fold(b.text or "") == heading then
                    offset, heading = size, nil
                end
                add((b.text or "") .. "\n\n")
            elseif b.kind == "img" then
                local marker = b.text and marker_of[resolve_href(chapter_dir, b.text)]
                add(marker and ("\27" .. marker .. "\27") or "[image]\n\n")
            elseif b.kind == "hr" then
                add("\n")
            end
        end

        local title = book.titles[href]
        if not title or title == "" then
            -- Without a table of contents (or before a large book reads it), the chapter's own heading.
            title = ((not book.toc_read or #book.toc == 0) and first_heading(blocks))
                or clip_text(book.title, MAX_LABEL_BYTES)
        end
        local turned = false
        local opts = {
            images = images,
            page = start and start.page,
            offset = offset,
            on_turn = function(page, _, byte_offset)
                turned = true
                save_pos(book_path, index, byte_offset, page, title)
            end,
            on_close = function(page, byte_offset)
                chapter_generation = chapter_generation + 1
                if not turned and offset and offset > 0 then
                    -- Closed before reaching the requested spot: the reported page is
                    -- not for this position, so keep the known one only if it matches.
                    local old_idx, old_off, old_page = load_pos(book_path)
                    if old_idx == index and old_off == byte_offset then
                        page = old_page
                    else
                        page = nil
                    end
                end
                save_pos(book_path, index, byte_offset, page, title)
            end,
            replace = ctx.replace,
            on_end = function(direction)
                open_chapter(
                    book_path,
                    book,
                    index + direction,
                    direction,
                    direction < 0 and { page = LAST_PAGE } or nil,
                    { replace = true }
                )
            end,
        }
        opts.text_size, opts.colors = reading_style()

        local ok, tv_err = plugin.show_text_view(title, table.concat(pieces), opts)
        if not ok then
            if not (ctx.replace and tv_err == "not open") then -- the user left the book
                plugin.show_toast(tv_err or tr("unavailable"))
            end
            return
        end
        if plugin.storage.get("continue") ~= book_path then
            plugin.storage.set("continue", book_path)
        end
    end

    if #entries == 0 or not ensure_cache() then
        show()
        return
    end
    local waiting = 0
    for i, entry in ipairs(entries) do
        local dest = picture_file(book_path, entry)
        if file_exists(dest) then
            ready[i] = dest
        else
            waiting = waiting + 1
        end
    end
    if waiting == 0 then
        show()
        return
    end
    plugin.show_toast(tr("Preparing pictures. This may take a while."))
    deferred = true
    -- Queued in reverse at the front, so they run in reading order ahead of
    -- any covers still being prepared.
    for i = #entries, 1, -1 do
        if not ready[i] then
            local entry = entries[i]
            queue_job({
                book = book_path,
                entry = entry,
                dest = picture_file(book_path, entry),
                w = PAGE_W,
                h = PAGE_H,
                done = function(path)
                    ready[i] = path
                    waiting = waiting - 1
                    if waiting == 0 then
                        show()
                    end
                end,
            }, true)
        end
    end
end

-- The table of contents as a list; without one, the spine items that have
-- text, labeled by their first heading. Past MAX_LIST_ROWS entries, a list
-- of ranges comes first.
local MAX_LIST_ROWS = 500

local function show_chapters(book_path)
    local book = parse_book_toc(book_path)
    if not book then
        return
    end
    if #book.spine == 0 then
        plugin.show_toast(tr("Empty spine"))
        return
    end

    local entries = {}
    local numbered = #book.toc == 0 and #book.spine > MAX_LIST_ROWS
    if #book.toc > 0 then
        for _, t in ipairs(book.toc) do
            -- A #id is found by its heading; without a match, the file's start.
            local index = book.spine_of[t.href]
            if index then -- an entry outside the spine cannot be opened
                local heading = t.frag ~= "" and t.title or nil
                entries[#entries + 1] = { label = t.title, index = index, heading = heading }
            end
        end
    elseif not numbered then
        for i = 1, #book.spine do
            local blocks = read_blocks(book_path, book, i)
            if blocks and block_content(blocks) then
                local label = first_heading(blocks) or string.format(tr("Section %d"), i)
                entries[#entries + 1] = { label = label, index = i }
            end
        end
    end
    local count = numbered and #book.spine or #entries
    if count == 0 then
        plugin.show_toast(tr("Nothing to read"))
        return
    end

    local list_title = book.title
    if book.author and book.author ~= "" then
        list_title = list_title .. " - " .. book.author
    end
    list_title = clip_text(list_title, 80)

    -- Entries first..last as one list. Long chapter titles wrap instead of scrolling.
    local function show_entries(first, last)
        local labels = {}
        for i = first, last do
            local label = numbered and string.format(tr("Section %d"), i) or entries[i].label
            labels[#labels + 1] = { label = label, wrap = true }
        end
        chapter_generation = chapter_generation + 1 -- drops a chapter still preparing pictures
        local list_handle
        list_handle = plugin.show_list(list_title, labels, function(i)
            local e = numbered and { index = first + i - 1 } or entries[first + i - 1]
            if e then
                open_chapter(book_path, book, e.index, 1, e.heading and { title = e.heading } or nil, { list = list_handle })
            end
        end)
    end

    if count <= MAX_LIST_ROWS then
        show_entries(1, count)
        return
    end
    local ranges, bounds = {}, {}
    for first = 1, count, MAX_LIST_ROWS do
        local last = math.min(first + MAX_LIST_ROWS - 1, count)
        ranges[#ranges + 1] = { label = first .. "-" .. last }
        bounds[#bounds + 1] = { first, last }
    end
    plugin.show_list(list_title, ranges, function(i)
        local b = bounds[i]
        if b then
            show_entries(b[1], b[2])
        end
    end)
end

local function open_chapters(book_path, origin)
    run_action(book_path, "chapters", origin, function()
        show_chapters(book_path)
    end)
end

-- Parses the OPF and, up to this many chapters, the table of contents so
-- chapters get names.
local function parse_book_named(book_path)
    local book = parse_book(book_path)
    if book and #book.spine <= 1000 then
        book = parse_book_toc(book_path)
    end
    return book
end

-- Opens the book at a given spine index and byte offset, or at its start.
local function open_book_at(book_path, index, offset, list_handle)
    run_action(book_path, "open", list_handle, function()
        local book = parse_book_named(book_path)
        if not book then
            return
        end
        if #book.spine == 0 then
            plugin.show_toast(tr("Empty spine"))
            return
        end

        if not index or index < 1 or index > #book.spine then
            index, offset = 1, 0
        end
        open_chapter(book_path, book, index, 1, { offset = offset or 0 }, { list = list_handle })
    end, tostring(index) .. ":" .. tostring(offset))
end

-- Opens the book at the saved spot, or its start.
local function open_book(book_path, list_handle)
    local saved_chap, saved_off = load_pos(book_path)
    open_book_at(book_path, saved_chap, saved_off, list_handle)
end

local function book_details(book_path)
    local title, author = cached_book_details(book_path)
    if not title or title == "" then
        title = clip_text((basename(book_path):gsub("%.[Ee][Pp][Uu][Bb]$", "")), MAX_LABEL_BYTES)
    end
    return title, author or ""
end

local function show_menu(title, items, on_select, selected)
    local ok, err = plugin.show_menu(title, items, on_select, selected and { selected = selected } or nil)
    if not ok then
        plugin.show_toast(err or tr("unavailable"))
    end
end

local function font_labels()
    local names = {}
    for i, name in ipairs(FONT_NAMES) do
        names[i] = tr(name)
    end
    return names
end

local function open_font_menu()
    show_menu(tr("Font size"), font_labels(), function(i)
        plugin.storage.set("font", tostring(i))
    end, stored_index("font", #FONT_NAMES, 2))
end

local function open_background_menu()
    local names = {}
    for i, bg in ipairs(BACKGROUNDS) do
        names[i] = tr(bg.name)
    end
    show_menu(tr("Background colour"), names, function(i)
        if i ~= CUSTOM then
            plugin.storage.set("bg", tostring(i))
            return
        end
        local current = math.tointeger(tonumber(plugin.storage.get("bg_custom") or ""))
        local ok, err = plugin.pick_color(current, nil, function(color)
            if color then
                plugin.storage.set("bg_custom", tostring(color))
                plugin.storage.set("bg", tostring(CUSTOM))
            end
        end)
        if not ok then
            plugin.show_toast(err or tr("unavailable"))
        end
    end, stored_index("bg", #names, 1))
end

local function add_bookmark_now(book_path)
    local saved_chap, saved_off, saved_page, saved_chapter = load_pos(book_path)
    if not saved_chap or saved_chap < 1 then
        plugin.show_toast(tr("Open the book first"))
        return
    end
    local chapter = saved_chapter
    if not chapter or chapter == "" then
        local book = parse_book_named(book_path)
        if book then
            local href = chapter_href(book, saved_chap)
            if href and book.titles[href] and book.titles[href] ~= "" then
                chapter = book.titles[href]
            end
        end
    end
    local list, err = load_bookmarks(book_path)
    if err then
        plugin.show_toast(tr("Could not save bookmark"))
        return
    end
    table.insert(list, 1, {
        index = saved_chap,
        offset = saved_off or 0,
        page = saved_page,
        chapter = sanitize_line(chapter),
    })
    local trimmed = false
    while #list > MAX_BOOKMARKS do
        list[#list] = nil
        trimmed = true
    end
    if not save_bookmarks(book_path, list) then
        plugin.show_toast(tr("Could not save bookmark"))
        return
    end
    if trimmed then
        plugin.show_toast(tr("Bookmark added, oldest removed"))
    else
        plugin.show_toast(tr("Bookmark added"))
    end
end

-- Not a run_action: it goes nowhere, so a book or chapter still opening stays
-- wanted. Only a position saved without a chapter title needs the book read.
local function add_bookmark(book_path)
    local index, _, _, chapter = load_pos(book_path)
    if not index or (chapter and chapter ~= "") then
        add_bookmark_now(book_path)
    else
        queue_job({ prep = function() add_bookmark_now(book_path) end }, true)
    end
end

local function open_bookmarks(book_path)
    local list, err = load_bookmarks(book_path)
    if err then
        plugin.show_toast(tr("unavailable"))
        return
    end
    if #list == 0 then
        plugin.show_toast(tr("No bookmarks"))
        return
    end

    local list_handle
    local function render(replace_handle)
        chapter_generation = chapter_generation + 1 -- drops a chapter still preparing pictures
        if #list == 0 then
            if replace_handle then
                list_handle = plugin.show_list(
                    tr("Bookmarks"),
                    { { label = tr("No bookmarks") } },
                    function() end,
                    { replace = replace_handle }
                )
            end
            return
        end
        local wrap = plugin.has_capability and plugin.has_capability("ui.list_wrap")
        local rows = {}
        for i = 1, #list do
            rows[i] = { label = bookmark_label(list[i], wrap and 511 or 159), wrap = wrap or nil }
        end
        local opts = {
            replace = replace_handle,
            on_hold = function(i)
                local bm = list[i]
                if not bm then
                    return
                end
                show_menu(clip_text(bookmark_label(bm, 159), 80), { tr("Delete bookmark") }, function()
                    local removed = table.remove(list, i)
                    if not save_bookmarks(book_path, list) then
                        table.insert(list, i, removed)
                        plugin.show_toast(tr("Could not delete bookmark"))
                        return
                    end
                    plugin.show_toast(tr("Bookmark deleted"))
                    render(list_handle)
                end)
            end,
        }
        list_handle = plugin.show_list(tr("Bookmarks"), rows, function(i)
            local bm = list[i]
            if bm then
                open_book_at(book_path, bm.index, bm.offset, list_handle)
            end
        end, opts)
    end

    render(nil)
end

-- Long press on a book.
local function open_book_menu(book_path, origin)
    local title = book_details(book_path)
    show_menu(
        clip_text(title, 80),
        { tr("Chapters"), tr("Add bookmark"), tr("Bookmarks"), tr("Font size"), tr("Background colour") },
        function(i)
            if i == 1 then
                open_chapters(book_path, origin)
            elseif i == 2 then
                add_bookmark(book_path)
            elseif i == 3 then
                open_bookmarks(book_path)
            elseif i == 4 then
                open_font_menu()
            else
                open_background_menu()
            end
        end
    )
end

-- Covers and titles not read yet are prepared in the background and appear
-- the next time a list opens.
local function queue_missing_covers(paths)
    if not ensure_cache() then
        return
    end
    for i = 1, #paths do
        local key = plugin.md5(paths[i])
        local _, _, details_cached = cached_book_details(paths[i])
        if (not file_exists(cover_file(paths[i])) and plugin.storage.get("nocover:" .. key) ~= "1")
            or not details_cached
        then
            queue_cover(paths[i])
        end
    end
end

-- The library: a grid of cover cards, the book read last first. Each book
-- opens at its own saved position; a long press offers its menu.
local function open_library()
    book_memo.path, book_memo.book = nil, nil
    current_action = nil
    local paths = scan_epub_files()
    if #paths == 0 then
        local items = {
            {
                label = tr("No EPUB books found\nCopy EPUB files into the Books folder on your SD card."),
                icon = ICON_EPUB,
                wrap = true,
            },
            { label = tr("Refresh library"), icon = ICON_EPUB },
        }
        plugin.show_list(tr("EPUB Reader"), items, function(index)
            if index == 2 then open_library() end
        end)
        return
    end

    local last = plugin.storage.get("continue")
    for i = 2, #paths do
        if paths[i] == last then
            table.insert(paths, 1, table.remove(paths, i))
            break
        end
    end

    local have_cache = ensure_cache()
    local items = {}
    for i = 1, #paths do
        local title, author = book_details(paths[i])
        local label = title .. (author ~= "" and ("\n" .. author) or "")
        local item = { label = clip_text(label, 511), icon = ICON_EPUB, wrap = true }
        local cover = cover_file(paths[i])
        if have_cache and file_exists(cover) then
            item.icon = cover
        end
        items[i] = item
    end
    queue_missing_covers(paths)

    chapter_generation = chapter_generation + 1 -- drops a chapter still preparing pictures
    local grid_handle
    local opts = {
        layout = "grid",
        columns = 2,
        on_hold = function(index)
            if paths[index] then
                open_book_menu(paths[index], grid_handle)
            end
        end,
    }
    grid_handle = plugin.show_list(tr("EPUB Reader"), items, function(index)
        if paths[index] then
            open_book(paths[index], grid_handle)
        end
    end, opts)
end

plugin.register_list_item("books", "EPUB Reader", open_library, {
    icon = ICON_EPUB,
})
