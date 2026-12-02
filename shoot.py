"""用本机 Chrome 打开项目页面并截图，验证前端可用。"""
import json
import os
import sys
import urllib.request
from playwright.sync_api import sync_playwright

BASE = "http://127.0.0.1:8000"
OUT = r"C:\deep seek\course_work\shots"
os.makedirs(OUT, exist_ok=True)


def post(path, payload):
    data = json.dumps(payload).encode()
    req = urllib.request.Request(BASE + path, data=data, headers={"Content-Type": "application/json"})
    try:
        with urllib.request.urlopen(req, timeout=15) as r:
            return json.loads(r.read())
    except urllib.error.HTTPError as e:
        return json.loads(e.read())


session = post("/api/auth/login", {"username": "demo_user", "password": "demo12345"})
token = session["token"]
print("token ok")

with sync_playwright() as p:
    browser = p.chromium.launch(channel="chrome", headless=True, args=["--force-device-scale-factor=1"])
    ctx = browser.new_context(viewport={"width": 1440, "height": 900}, device_scale_factor=1, locale="zh-CN")
    page = ctx.new_page()
    page.goto(BASE, wait_until="networkidle", timeout=30000)
    page.wait_for_timeout(1200)
    page.screenshot(path=os.path.join(OUT, "01-login.png"))
    print("login shot")

    page.evaluate(f"localStorage.setItem('rec-token', {json.dumps(token)}); localStorage.setItem('rec-username','demo_user')")
    page.reload(wait_until="networkidle", timeout=30000)
    page.wait_for_timeout(2500)
    page.screenshot(path=os.path.join(OUT, "02-feed.png"))
    print("feed shot")

    try:
        page.get_by_text("控制台", exact=False).first.click(timeout=8000)
        page.wait_for_timeout(2500)
        page.screenshot(path=os.path.join(OUT, "03-dashboard.png"), full_page=True)
        print("dashboard shot")
    except Exception as exc:
        print("dashboard click failed:", exc)

    print("title:", page.title())
    browser.close()
