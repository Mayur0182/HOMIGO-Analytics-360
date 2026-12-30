"""Capture the original eight HTML report pages locally, using Playwright."""
from pathlib import Path
from playwright.sync_api import sync_playwright
ROOT = Path(__file__).resolve().parents[1]
dashboard = ROOT / "05_power_bi" / "HOMIGO_Intelligence_Dashboard.html"
out = ROOT / "screenshots"
out.mkdir(exist_ok=True)
if not dashboard.exists():
    raise SystemExit("Full dashboard not included in public clone; use authorized private copy.")
with sync_playwright() as p:
    browser = p.chromium.launch()
    page = browser.new_page(viewport={"width": 1440, "height": 1050}, device_scale_factor=1)
    page.goto(dashboard.as_uri(), wait_until="load", timeout=60000)
    page.wait_for_function("typeof Chart !== 'undefined' && typeof tailwind !== 'undefined'", timeout=30000)
    for button in page.locator("#navBar button").all():
        name = button.get_attribute("data-page")
        button.click()
        page.wait_for_timeout(1200)
        page.screenshot(path=str(out / f"{name}.png"), full_page=True)
    browser.close()
print(f"Captured dashboard pages to {out}")
