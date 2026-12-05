@echo off
REM ------------------------------
REM GALERIE D'IMAGES - MAÎTRE PASCAL
REM ------------------------------

setlocal enabledelayedexpansion

REM --- Couleurs console ---
set "COL_TITRE=0E"
set "COL_INFO=0B"
set "COL_STD=0F"

REM --- Paramètres ---
set "DOSSIER_IMAGES=Images"
set "PAR_PAGE=40"
set "PAGE_DIR=pages"

if not exist "%PAGE_DIR%" mkdir "%PAGE_DIR%"

color %COL_TITRE%
echo =========================================
echo   GENERATION DE LA GALERIE - MAÎTRE PASCAL
echo =========================================
color %COL_STD%
echo.

REM --- Récupération des fichiers (toutes extensions) ---
set /a COUNT=0
for %%F in ("%DOSSIER_IMAGES%\*.jpg" "%DOSSIER_IMAGES%\*.jpeg" "%DOSSIER_IMAGES%\*.png" "%DOSSIER_IMAGES%\*.gif" "%DOSSIER_IMAGES%\*.bmp" "%DOSSIER_IMAGES%\*.webp" "%DOSSIER_IMAGES%\*.svg") do (
    set /a COUNT+=1
    set "FICHIER[!COUNT!]=%%~nF"
    set "EXT[!COUNT!]=%%~xF"
)

set /a TOTAL=%COUNT%
set /a NB_PAGES=(TOTAL + PAR_PAGE - 1) / PAR_PAGE

color %COL_INFO%
echo %TOTAL% fichiers trouvés.
echo %NB_PAGES% pages à générer.
color %COL_STD%
echo.

REM --- Création sécurisée des pages grand format ---
echo Création des pages individuelles...
for %%F in (%DOSSIER_IMAGES%\*.jpg %DOSSIER_IMAGES%\*.jpeg %DOSSIER_IMAGES%\*.png %DOSSIER_IMAGES%\*.gif %DOSSIER_IMAGES%\*.bmp %DOSSIER_IMAGES%\*.webp %DOSSIER_IMAGES%\*.svg) do (
    set "NOM=%%~nF"
    set "EXT_FILE=%%~xF"
    set "FICHIER_HTML=%PAGE_DIR%\!NOM!.html"
    
    (
      echo ^<!DOCTYPE html^>
      echo ^<html lang="fr"^>
      echo ^<head^>
      echo ^<meta charset="UTF-8"^>
      echo ^<title^>!NOM!^</title^>
      echo ^<style^>
      echo body { text-align:center; background:#111; color:#eee; font-family:Georgia,serif; }
      echo img { max-width:90%%; height:auto; border:6px solid #444; border-radius:10px; margin-top:40px; }
      echo a { color:#ccc; text-decoration:none; font-size:20px; display:inline-block; margin-top:20px; }
      echo a:hover { color:white; }
      echo button { padding:8px 16px; font-size:16px; border-radius:8px; border:none; background:#555; color:#fff; cursor:pointer; margin:5px; }
      echo button:hover { background:#777; }
      echo ^</style^>
      echo ^<link rel="icon" href="https://filedn.eu/llN3kr5vmyEBPIWCwFj3O6h/Site_Web/favicondepascal.png" type="image/png"^>
      echo ^<link rel="icon" href="https://filedn.eu/llN3kr5vmyEBPIWCwFj3O6h/Site_Web/favicondepascal.ico" type="image/x-icon"^>
      echo ^<link rel="shortcut icon" href="https://filedn.eu/llN3kr5vmyEBPIWCwFj3O6h/Site_Web/favicondepascal.ico" type="image/x-icon"^>
      echo ^<link rel="stylesheet" type="text/css" href="https://filedn.eu/llN3kr5vmyEBPIWCwFj3O6h/Site_Web/style.css"^>
      echo ^<link rel="stylesheet" href="https://filedn.eu/llN3kr5vmyEBPIWCwFj3O6h/Site_Web/basedusite.css"^>
      echo ^<script src="https://filedn.eu/llN3kr5vmyEBPIWCwFj3O6h/Site_Web/script.js"^>^</script^>
      echo ^<script src="https://filedn.eu/llN3kr5vmyEBPIWCwFj3O6h/Site_Web/menu.js" defer^>^</script^>
      echo ^<script src="https://filedn.eu/llN3kr5vmyEBPIWCwFj3O6h/Site_Web/couleurs.js"^>^</script^>
      echo ^</head^>
      echo ^<body^>
      echo ^<nav class="social-menu"^>
      echo ^<ul^>
      echo ^<li^>^<a href="https://fr.pinterest.com/pascal509/mes-tableaux-tous-genre/" target="_blank"^>Pinterest^</a^>^</li^>
      echo ^<li^>^<a href="https://www.flickr.com/photos/delfossepascal" target="_blank"^>Flickr^</a^>^</li^>
      echo ^<li^>^<a href="https://www.tumblr.com/lestoilesdepascal" target="_blank"^>Tumblr^</a^>^</li^>
      echo ^<li^>^<a href="https://x.com/PascalDelfossee" target="_blank"^>X^</a^>^</li^>
      echo ^<li^>^<a href="https://www.tiktok.com/@delfossepascal" target="_blank"^>TikTok^</a^>^</li^>
      echo ^<li^>^<a href="https://www.youtube.com/c/DelfossePascal" target="_blank"^>YouTube^</a^>^</li^>
      echo ^</ul^>
      echo ^</nav^>
      echo ^<div style="text-align:center; margin-top:20px;"^>
      echo ^<button onclick="window.print()"^>🖨️ Imprimer^</button^>
      echo ^<a href="../index.html" style="display:inline-block; padding:8px 16px; font-size:16px; border-radius:8px; background:#777; color:#fff; text-decoration:none; margin:5px;"^>🏠 Retour à l'index^</a^>
      echo ^</div^>
      echo ^<h1^>!NOM!^</h1^>
      echo ^<img src="../%DOSSIER_IMAGES%/!NOM!!EXT_FILE!" alt="!NOM!"^>
      echo ^</body^>
      echo ^</html^>
    ) > "!FICHIER_HTML!"
)

REM --- Génération des pages miniatures ---
echo Création des pages miniatures...
set /a PAGE=1
set /a INDEX=0

:CREERPAGE
set "FICHIER_SORTIE=index.html"
if %PAGE% GTR 1 set "FICHIER_SORTIE=page%PAGE%.html"

(
    echo ^<!DOCTYPE html^>
    echo ^<html lang="fr"^>
    echo ^<head^>
    echo ^<meta charset="UTF-8"^>
    echo ^<title^>Galerie - Page %PAGE%^</title^>
    echo ^<style^>
    echo body { background:#202020; color:white; font-family:Georgia,serif; margin:40px; }
    echo .grid { display:grid; grid-template-columns:repeat(auto-fill,minmax(180px,1fr)); gap:15px; }
    echo img { width:100%%; height:180px; object-fit:cover; border-radius:10px; border:3px solid #444; transition:transform 0.2s; }
    echo img:hover { transform:scale(1.05); border-color:#888; }
    echo a { text-decoration:none; }
    echo nav { text-align:center; margin-top:20px; }
    echo nav a { color:#ccc; margin:0 10px; }
    echo nav a:hover { color:white; }
    echo ^</style^>
    echo ^</head^>
    echo ^<body^>
    echo ^<h1 style="text-align:center;"^>Galerie - Page %PAGE%/%NB_PAGES%^</h1^>
    echo ^<div class="grid"^>
) > "%FICHIER_SORTIE%"

for /L %%i in (1,1,%PAR_PAGE%) do (
    set /a INDEX=(PAGE-1)*PAR_PAGE+%%i
    if !INDEX! LEQ %TOTAL% (
        set "NOM=!FICHIER[!INDEX!]!"
        set "EXT_IMG=!EXT[!INDEX!]!"
        echo ^<a href="%PAGE_DIR%/!NOM!.html"^>^<img src="%DOSSIER_IMAGES%/!NOM!!EXT_IMG!" alt="!NOM!"^>^</a^> >> "%FICHIER_SORTIE%"
    )
)

(
    echo ^</div^>
    echo ^<nav^>
) >> "%FICHIER_SORTIE%"

for /L %%p in (1,1,%NB_PAGES%) do (
    if %%p==%PAGE% (
        echo ^<strong^>[%%p]^</strong^> >> "%FICHIER_SORTIE%"
    ) else (
        if %%p==1 (
            echo ^<a href="index.html"^>%%p^</a^> >> "%FICHIER_SORTIE%"
        ) else (
            echo ^<a href="page%%p.html"^>%%p^</a^> >> "%FICHIER_SORTIE%"
        )
    )
)

(
    echo ^</nav^>
    echo ^</body^>
    echo ^</html^>
) >> "%FICHIER_SORTIE%"

set /a PAGE+=1
if %INDEX% LSS %TOTAL% goto CREERPAGE

color %COL_TITRE%
echo.
echo ✅ Galerie terminée !
echo %NB_PAGES% pages créées dans le répertoire racine
echo Pages individuelles créées dans le dossier %PAGE_DIR%
color %COL_STD%
pause