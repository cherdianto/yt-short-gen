# yt-short-gen

AI clipping and short/reels generator built on [OpenShorts](https://github.com/mutonby/openshorts) (MIT), pinned as a git submodule in `vendor/openshorts`, deployed on Coolify.

## Clone on a new device
```bash
git clone --recurse-submodules https://github.com/cherdianto/yt-short-gen.git
cp .env.example .env   # fill in values, never commit .env
```

## Layout
- `docker-compose.yml`: production stack, builds OpenShorts from the patched fork cherdianto/openshorts-patched (upstream 8779f2e plus a mediapipe 0.10.15 pin, because 0.10.14 was removed from PyPI) via git context (backend 18 GB / 12 cores, renderer 3 GB, nginx gateway; stack budget 24 GB / 12 cores)
- `gateway/`: nginx serving the dashboard, proxying the API, HTTP basic auth (OpenShorts has no login in self-host mode)
- `vendor/openshorts`: upstream, pinned at 8779f2e. Update with `git -C vendor/openshorts checkout <sha>`

## Deployment (Coolify)
- Coolify `http://103.75.84.159:8000`, project "Short Generator" (`gzlsoo08zymb3mikcdq1yft3`), env `production` (`ye4920paxwl4muavptopqcgu`), server `ea40e9y3wi9oncmfdqyqroei`
- Build pack: Docker Compose, git submodules enabled
- Domains on the `gateway` service (port 80): `https://clip.webcreatia.com,https://api-clip.webcreatia.com` (both reach the same gateway; the app uses same-origin API calls)
- Env vars to set in Coolify: `BASIC_AUTH_USER`, `BASIC_AUTH_PASSWORD`, optional `WHISPER_MODEL`, `MAX_CONCURRENT_JOBS`, `OUTPUT_MAX_GB`, `YOUTUBE_COOKIES`
- Gemini API key (Google AI Studio): set `GEMINI_API_KEY` in Coolify (server fallback, works for API/MCP too), or enter it per browser in the app's Settings page

## Status
- [x] Deployed and running on Coolify (app uuid `xbw7oooprhfszjjwfbmuftj9`): https://clip.webcreatia.com and https://api-clip.webcreatia.com (basic auth: user `admin`, password in local `.env` / Coolify env vars)
- [x] Backend `/health/ready` and dashboard respond 200 through the gateway
- [x] Compose now passes `LLM_BASE_URL`, `LLM_API_KEY`, `LLM_MODEL` (empty = unset, falls back to Gemini). For OpenRouter set in Coolify: `LLM_BASE_URL=https://openrouter.ai/api/v1`, `LLM_API_KEY`, `LLM_MODEL`, then redeploy
- [ ] OpenRouter variables not yet set in Coolify (until then clip selection needs `GEMINI_API_KEY` or the key in the app's Settings page)
- [ ] End-to-end clip test with a real video not done yet
- Note: upstream OpenShorts pins `mediapipe==0.10.14`, which is gone from PyPI; we build from the fork `cherdianto/openshorts-patched` (0.10.15, a relaxed `pip check`, Upload-Post key made optional, a `COPY_LANGUAGE` override, and a `CLIP_PROFILE=dakwah` prompt addendum in `gemini_worker.py`). Check upstream before updating the fork.
