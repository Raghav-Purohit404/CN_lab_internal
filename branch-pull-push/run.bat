@echo on
cd /d "%~dp0.."
git checkout main
git pull origin main
git checkout -B feature-demo
echo Change on feature-demo at %DATE% %TIME% >> branch-pull-push\demo.txt
git add branch-pull-push\demo.txt
git commit -m "Add change on feature-demo"
git push -u origin feature-demo
git checkout main
git merge --no-ff feature-demo -m "Merge feature-demo into main"
git push origin main
git branch -a
git log --oneline --graph -6
pause
