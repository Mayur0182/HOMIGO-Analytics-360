# Dashboard preview and screenshots

The original dashboard HTML has eight pages and embedded snapshot data. It remains in the delivered local package, ignored by Git pending redistribution review. It needs internet access to Chart.js, Tailwind and Google Fonts. The preview PNG is a newly generated static aggregate dashboard export, not a browser screenshot of the original. The runtime here did not have a functioning Chromium binary, so the original dashboard was not rendered or interactively tested.

To create genuine screenshots on your Windows machine:
```powershell
.\.venv\Scripts\python.exe -m pip install -r requirements-preview.txt
.\.venv\Scripts\python.exe -m playwright install chromium
.\.venv\Scripts\python.exe scripts\capture_dashboard.py
```
This creates eight page screenshots under screenshots/ (ignored by Git). Inspect them before publishing; they can display embedded data. For a live full-dashboard deployment, after confirming rights, copy the approved dashboard to docs/assets/full-dashboard.html and remove its specific ignore rule only after review; link it from docs/index.html. The included Pages workflow deploys docs only, not the full project or local files. Do not publish the zipped project.
