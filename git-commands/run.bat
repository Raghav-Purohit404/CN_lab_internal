@echo on
cd /d "%~dp0.."
git --version
git config user.name
git remote -v
git status
echo Run at %DATE% %TIME% >> git-commands\notes.txt
git add git-commands\notes.txt
git commit -m "Demonstrate basic git commands"
git push origin main
git log --oneline -5
pause
