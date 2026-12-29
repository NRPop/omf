FROM python:3.11-slim-bookworm
ENV PYTHONUNBUFFERED=1 PYTHONDONTWRITEBYTECODE=1 PLAYWRIGHT_BROWSERS_PATH=/ms-playwright
WORKDIR /app
RUN apt-get update && apt-get install -y --no-install-recommends libatomic1 && rm -rf /var/lib/apt/lists/*
RUN pip install --no-cache-dir playwright==1.66.0 && python -m playwright install --with-deps --only-shell chromium
COPY farm.py ./
# Default: isolated Chromium smoke test. No live game or account session.
CMD ["python", "-u", "-c", "from playwright.sync_api import sync_playwright; p=sync_playwright().start(); b=p.chromium.launch(headless=True); page=b.new_page(); page.set_content('<h1>Cloud smoke test</h1>'); print('Chromium ready:',page.locator('h1').inner_text()); page.wait_for_timeout(60000); b.close(); p.stop(); print('Smoke test completed')"]
