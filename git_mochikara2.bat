chcp 65001
rem .\bin\git_mochikara2.bat
rem https://utasachi.github.io/
cd /d C:\mochikara2
bin\yt-dlp.exe -U
ahk\MochiutaSC\bin\yt-dlp.exe -U
"C:\Program Files\AutoHotkey\Compiler\Ahk2Exe.exe" /in "ahk\MochiutaSC\MochiutaSC.ahk" /out "ahk\MochiutaSC\MochiutaSC.exe"
"C:\mochikara2\bin\Sync_mochikara2OneDrive.ffs_gui"
if exist D:\ (
    "C:\mochikara2\bin\Sync_mochikara2D.ffs_gui"
) else (
    echo Dドライブが存在しません
)

pause "git 実行してもよろしいですか？"
cd /d D:\karaoke\プレイリスト
chcp 932
git add .
git diff --cached --quiet
if %errorlevel%==0 goto end1
git commit -m "auto update"
git push --force
:end1

cd /d C:\mochikara2\htdocs
git add .
git diff --cached --quiet
if %errorlevel%==0 goto end2
git commit -m "auto update"
git push --force
:end2

cd /d C:\mochikara2\cgi-bin
git add .
git diff --cached --quiet
if %errorlevel%==0 goto end3
git commit -m "auto update"
git push --force
:end3

cd /d C:\mochikara2\bin
git add .
git diff --cached --quiet
if %errorlevel%==0 goto end4
git commit -m "auto update"
git push --force
:end4

cd /d C:\mochikara2\ahk\MochiutaSC
git add . 
git diff --cached --quiet
if %errorlevel%==0 goto end5
git commit -m "auto update"
git push --force
:end5
pause