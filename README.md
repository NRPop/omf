# Railway cloud preparation

This branch leaves the existing farm script and main branch unchanged. It is prepared for a short browser compatibility test, not a verified cloud deployment.

## First deploy
- Select the railway-cloud branch as the source in Railway.
- Verify the workspace is on the recurring Free plan or that trial testing was separately authorized. Do not upgrade to a paid tier.
- Keep the Dockerfile start command and set Restart Policy to Never before deploying. Do not configure a public domain, cron, or automatic retries.
- The default command runs one headless Chromium smoke test using an inline page for 60 seconds, then closes. Expected log: Chromium ready; Smoke test completed. No game account or session is loaded. Check peak RAM and CPU in Metrics.
- Only after a successful smoke test and checking the game rules, use a separately authorized anonymous game-page test with Start Command python -u farm.py and STAY_SECONDS=300. Five hours corresponds to STAY_SECONDS=18000, but actual memory use, uninterrupted runtime and recurring free quota are unverified.

## Account safety
Do not commit storage-state JSON, cookies, credentials, or game screenshots. The build context contains only the required public source files. No real login session is included or needed for the smoke test. Any future use of account authentication requires explicit consent and a private service secret, not GitHub or chat.

Railway Free service limitations: https://docs.railway.com/pricing/free-plan
