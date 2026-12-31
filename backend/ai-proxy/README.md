# N42 AI trial gateway

Text summaries and image descriptions use `https://m.si46.world/n42/ai/v1/chat/completions`.
The mobile app sends its current Matrix access token. The gateway validates it
against the fixed homeserver. Local inference receives no credentials.
The app never receives the provider key. Account switching resolves the current
token for every request.

## Production inference (2026-12-31)

Use inference.yaml on the gateway host with the preloaded n42-inference volume.
Run docker-compose -f inference.yaml up -d and verify ollama list inside the service
for qwen3:1.7b (8f68893c685c) and moondream:1.8b (55fc3abd3867).
Install local.conf in /etc/systemd/system/n42-ai.service.d, daemon-reload and
restart n42-ai. One concurrent request, same UTC quotas as below, no cloud
fallback. Inputs over 3200 UTF-8 bytes including 12 bytes per message return
413 before reservation. Answers capped at 320 tokens. Image answers use a
96-token English caption as context, unsuitable for precise OCR or transactions.
For explicit rollback remove local.conf, reload units and restart with the
original protected environment file. Preserve the SQLite database.

## Legacy OpenRouter trial policy

- Only `openrouter/free`; caller-selected paid models are ignored.
- Provider data collection is denied; no fallback to training-permitted providers.
- 40 requests per user/day, 50 total/day, 15 total/minute, four upstream requests
  in flight. UTC windows. SQLite reservations survive restart and failed upstream
  attempts count toward the quota. Local synthetic tests also consume quota.
- At most 128,000 text characters and 2,048 output tokens. One inline JPEG, PNG,
  or WebP up to 2 MiB per request; remote image URLs are rejected. The app resizes
  images to 1,280 pixels and compresses to JPEG before upload. No image generation.
- Image translation batches recognized text into one request after user consent,
  rather than spending one request per OCR block. Upstream free limits still apply.
- Streaming UI receives a single completed text chunk in proxy mode.
- No prompt/token logging. SQLite stores user ID and time bucket only and removes
  previous days on the next reservation. Key validity is controlled by OpenRouter.
- Free provider availability varies. Empty completions and provider failures return
  a generic 503; no automatic retries consuming more of the free quota.

## Deployment

The deployed single instance runs on the HTTPS gateway host, listening only on
127.0.0.1:8099. Install server.py to /opt/n42-ai/server.py and n42-ai.service to
/etc/systemd/system/. Store OPENROUTER_API_KEY in /etc/n42-ai/openrouter.env,
root-only 0600; never copy it into the repository or Flutter build defines.
Systemd creates /var/lib/n42-ai for the persistent database.

Add nginx-location.conf to the existing m.si46.world HTTPS server and define
`limit_req_zone $binary_remote_addr zone=n42_ai:10m rate=2r/s;` in the HTTP context.
Run `nginx -t` before reload. The original site configuration is backed up as
`m.si46.world.conf.before-n42-ai`. Roll back the location before stopping the service.
Do not scale to multiple instances without a shared quota store.

## Validation (2026-09-20)

`python3 -m unittest discover -s backend/ai-proxy -v`: seven tests passed.
Direct OpenRouter and deployed gateway both returned HTTP 200 Chinese summaries
using synthetic text. Invalid Matrix credentials returned 401. Disposable Matrix
accounts were deactivated. A 160-token free-router attempt returned an empty/failing
completion (gateway 503); the 1,024-token smoke succeeded. Native App acceptance
and sustained production load remain unverified.

## Production update (2026-12-31)

The m.si46.world gateway runs n42-ai.service. Release cb5b38f42 passed
21 tests on the host. Only server.py changed. The restart retained the
existing /var/lib/n42-ai/usage.sqlite quota database. Anonymous requests
returned 401. Two temporary Matrix accounts received nonempty completions
for synthetic prompts and were deactivated. For rollback, restore
/opt/n42-ai/server.py.before-cb5b38f42 atomically as server.py and restart
only n42-ai.service. Keep the current quota database.

## Provider throttling (2026-12-31)

Release 46d45d5c7 supersedes cb5b38f42. A provider 429 starts a short
in-memory cooldown for image or text requests separately. Use numeric
Retry-After seconds (1–300), otherwise 60 seconds. During that interval
the gateway authenticates the caller, returns 429 with Retry-After and
does not reserve another quota slot or call the provider. Already running
calls still count. A restart clears the cooldown but preserves SQLite usage.
The rollback file is /opt/n42-ai/server.py.before-46d45d5c7.
