@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

echo ========================================
echo Recherche de tous les fichiers index.html
echo ========================================
echo.

:: Supprimer les anciens fichiers s'ils existent
if exist "Hyperlien.txt" del "Hyperlien.txt"
if exist "adresse.html" del "adresse.html"

:: Créer l'en-tête du fichier texte
echo Liste des fichiers index.html trouvés > Hyperlien.txt
echo ======================================= >> Hyperlien.txt
echo. >> Hyperlien.txt

:: Compteur
set count=0

:: Créer l'en-tête HTML
echo ^<!DOCTYPE html^> > adresse.html
echo ^<html lang="fr"^> >> adresse.html
echo ^<head^> >> adresse.html
echo     ^<meta charset="UTF-8"^> >> adresse.html
echo     ^<meta name="viewport" content="width=device-width, initial-scale=1.0"^> >> adresse.html
echo     ^<title^>Liste des Pages Index^</title^> >> adresse.html
echo     ^<style^> >> adresse.html
echo         * { margin: 0; padding: 0; box-sizing: border-box; } >> adresse.html
echo         body { >> adresse.html
echo             background: linear-gradient(135deg, #1a0000 0%%, #330000 50%%, #1a0000 100%%); >> adresse.html
echo             font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; >> adresse.html
echo             min-height: 100vh; >> adresse.html
echo             padding: 20px; >> adresse.html
echo             overflow-x: hidden; >> adresse.html
echo         } >> adresse.html
echo         .container { >> adresse.html
echo             max-width: 1200px; >> adresse.html
echo             margin: 0 auto; >> adresse.html
echo             position: relative; >> adresse.html
echo             z-index: 10; >> adresse.html
echo         } >> adresse.html
echo         h1 { >> adresse.html
echo             text-align: center; >> adresse.html
echo             color: #ff6600; >> adresse.html
echo             font-size: 3em; >> adresse.html
echo             margin-bottom: 10px; >> adresse.html
echo             text-shadow: 0 0 20px #ff3300, 0 0 40px #ff6600; >> adresse.html
echo             animation: flicker 2s infinite alternate; >> adresse.html
echo         } >> adresse.html
echo         .subtitle { >> adresse.html
echo             text-align: center; >> adresse.html
echo             color: #ffaa00; >> adresse.html
echo             font-size: 1.2em; >> adresse.html
echo             margin-bottom: 40px; >> adresse.html
echo             opacity: 0.9; >> adresse.html
echo         } >> adresse.html
echo         .link-card { >> adresse.html
echo             background: linear-gradient(135deg, #330000 0%%, #4d0000 100%%); >> adresse.html
echo             border: 2px solid #ff6600; >> adresse.html
echo             border-radius: 15px; >> adresse.html
echo             padding: 20px; >> adresse.html
echo             margin: 20px 0; >> adresse.html
echo             transition: all 0.3s ease; >> adresse.html
echo             position: relative; >> adresse.html
echo             overflow: hidden; >> adresse.html
echo             box-shadow: 0 5px 15px rgba(255, 102, 0, 0.3); >> adresse.html
echo         } >> adresse.html
echo         .link-card::before { >> adresse.html
echo             content: ''; >> adresse.html
echo             position: absolute; >> adresse.html
echo             top: -50%%; >> adresse.html
echo             left: -50%%; >> adresse.html
echo             width: 200%%; >> adresse.html
echo             height: 200%%; >> adresse.html
echo             background: radial-gradient(circle, rgba(255,102,0,0.1) 0%%, transparent 70%%); >> adresse.html
echo             animation: pulse 3s infinite; >> adresse.html
echo         } >> adresse.html
echo         .link-card:hover { >> adresse.html
echo             transform: translateY(-5px) scale(1.02); >> adresse.html
echo             border-color: #ffaa00; >> adresse.html
echo             box-shadow: 0 10px 30px rgba(255, 170, 0, 0.5); >> adresse.html
echo         } >> adresse.html
echo         .link-number { >> adresse.html
echo             display: inline-block; >> adresse.html
echo             background: linear-gradient(135deg, #ff3300, #ff6600); >> adresse.html
echo             color: #fff; >> adresse.html
echo             width: 40px; >> adresse.html
echo             height: 40px; >> adresse.html
echo             border-radius: 50%%; >> adresse.html
echo             text-align: center; >> adresse.html
echo             line-height: 40px; >> adresse.html
echo             font-weight: bold; >> adresse.html
echo             margin-right: 15px; >> adresse.html
echo             box-shadow: 0 0 15px rgba(255, 51, 0, 0.6); >> adresse.html
echo         } >> adresse.html
echo         .link-path { >> adresse.html
echo             color: #ffcc00; >> adresse.html
echo             font-size: 0.9em; >> adresse.html
echo             margin-bottom: 10px; >> adresse.html
echo             font-family: 'Courier New', monospace; >> adresse.html
echo         } >> adresse.html
echo         .link-url { >> adresse.html
echo             color: #ff9933; >> adresse.html
echo             text-decoration: none; >> adresse.html
echo             font-size: 1.1em; >> adresse.html
echo             font-weight: 500; >> adresse.html
echo             transition: all 0.3s ease; >> adresse.html
echo             position: relative; >> adresse.html
echo             z-index: 1; >> adresse.html
echo         } >> adresse.html
echo         .link-url:hover { >> adresse.html
echo             color: #ffdd00; >> adresse.html
echo             text-shadow: 0 0 10px #ff6600; >> adresse.html
echo         } >> adresse.html
echo         .flame { >> adresse.html
echo             position: fixed; >> adresse.html
echo             bottom: -50px; >> adresse.html
echo             width: 100px; >> adresse.html
echo             height: 150px; >> adresse.html
echo             background: radial-gradient(ellipse at center, #ff3300 0%%, #ff6600 50%%, transparent 70%%); >> adresse.html
echo             border-radius: 50%% 50%% 50%% 50%% / 60%% 60%% 40%% 40%%; >> adresse.html
echo             animation: flameMove 5s infinite ease-in-out; >> adresse.html
echo             opacity: 0.6; >> adresse.html
echo             z-index: 1; >> adresse.html
echo         } >> adresse.html
echo         .flame:nth-child(odd) { animation-duration: 7s; } >> adresse.html
echo         @keyframes flicker { >> adresse.html
echo             0%%, 100%% { text-shadow: 0 0 20px #ff3300, 0 0 40px #ff6600; } >> adresse.html
echo             50%% { text-shadow: 0 0 30px #ff3300, 0 0 60px #ff6600, 0 0 80px #ffaa00; } >> adresse.html
echo         } >> adresse.html
echo         @keyframes pulse { >> adresse.html
echo             0%%, 100%% { transform: scale(1) rotate(0deg); opacity: 0.3; } >> adresse.html
echo             50%% { transform: scale(1.5) rotate(180deg); opacity: 0.1; } >> adresse.html
echo         } >> adresse.html
echo         @keyframes flameMove { >> adresse.html
echo             0%%, 100%% { transform: translateY(0) scaleY(1); } >> adresse.html
echo             50%% { transform: translateY(-30px) scaleY(1.2); } >> adresse.html
echo         } >> adresse.html
echo     ^</style^> >> adresse.html
echo ^</head^> >> adresse.html
echo ^<body^> >> adresse.html
echo     ^<div class="flame" style="left: 10%%; animation-delay: 0s;"^>^</div^> >> adresse.html
echo     ^<div class="flame" style="left: 30%%; animation-delay: 1s;"^>^</div^> >> adresse.html
echo     ^<div class="flame" style="left: 50%%; animation-delay: 2s;"^>^</div^> >> adresse.html
echo     ^<div class="flame" style="left: 70%%; animation-delay: 1.5s;"^>^</div^> >> adresse.html
echo     ^<div class="flame" style="left: 90%%; animation-delay: 0.5s;"^>^</div^> >> adresse.html
echo     ^<div class="container"^> >> adresse.html
echo         ^<h1^>🔥 Liste des Pages Index 🔥^</h1^> >> adresse.html
echo         ^<p class="subtitle"^>Tous les fichiers index.html découverts^</p^> >> adresse.html

:: Chercher tous les index.html et créer les liens
for /f "delims=" %%f in ('dir /s /b index.html 2^>nul') do (
    set /a count+=1
    echo %%f >> Hyperlien.txt
    
    :: Créer le chemin relatif
    set "fullpath=%%f"
    set "fullpath=!fullpath:\=/!"
    
    echo         ^<div class="link-card"^> >> adresse.html
    echo             ^<span class="link-number"^>!count!^</span^> >> adresse.html
    echo             ^<div class="link-path"^>📁 %%f^</div^> >> adresse.html
    echo             ^<a href="file:///%%f" class="link-url" target="_blank"^>🔗 Ouvrir cette page^</a^> >> adresse.html
    echo         ^</div^> >> adresse.html
)

:: Fermer le HTML
echo     ^</div^> >> adresse.html
echo ^</body^> >> adresse.html
echo ^</html^> >> adresse.html

:: Afficher les résultats
echo. >> Hyperlien.txt
echo ======================================= >> Hyperlien.txt
echo Total: %count% fichier(s) index.html trouvé(s) >> Hyperlien.txt

echo.
echo ✓ Recherche terminée !
echo.
echo %count% fichier(s) index.html trouvé(s)
echo.
echo Fichiers créés:
echo   - Hyperlien.txt (liste des chemins)
echo   - adresse.html (page web avec liens)
echo.
echo Appuyez sur une touche pour ouvrir adresse.html...
pause >nul

:: Ouvrir la page HTML dans le navigateur par défaut
start adresse.html

endlocal