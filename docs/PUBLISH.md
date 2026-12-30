# Publish to GitHub

1. Extract the delivered ZIP and open the inner HOMIGO-Analytics-360 folder. Keep the complete original ZIP private.
2. Create an empty **private** repository at https://github.com/new with name HOMIGO-Analytics-360. Do not initialize with README, license, or gitignore.
3. From PowerShell in that project folder:

```powershell
git init
git branch -M main
git add .
git status --short
git diff --cached --stat
git ls-files
```

Verify *no* private_reference, cleaned CSVs, .db, full dashboard, executed outputs or raw data are staged. Do not use git add -f. If any sensitive files are already tracked, stop and remove from the index before committing. Review all staged content.
```powershell
git commit -m "Initial release: HOMIGO Analytics 360 portfolio"
git remote add origin https://github.com/YOUR_USERNAME/HOMIGO-Analytics-360.git
git push -u origin main
```
Replace YOUR_USERNAME; authenticate using Git Credential Manager/browser if prompted. If Git asks for your identity, set git config user.name and git config user.email with your own values.

4. Review data use, verify your own code ownership and choose a license if desired. Make public only when satisfied. GitHub Pages can expose its content publicly; confirm the repo and Pages visibility suit your intention.
5. In Settings > Pages, select **GitHub Actions** as source. The workflow runs only via Actions > Deploy portfolio to Pages > Run workflow. It publishes docs/ only. The URL is typically https://YOUR_USERNAME.github.io/HOMIGO-Analytics-360/ after successful deployment; use the actual deployment URL shown in GitHub.
