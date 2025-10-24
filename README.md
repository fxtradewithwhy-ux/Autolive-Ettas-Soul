# AutoLiveSuite — Ready-to-deploy (Cloud Run) 🎬🚀

This repository contains a ready-to-deploy setup for **simulated livestreams + scheduler + multi-stream (YouTube/Twitch/TikTok)**.
It is aimed at people who want a plug-and-play container to deploy to **Google Cloud Run** or run locally with Docker.

**What's inside**
- `backend/` — Node/Express backend that handles OAuth (YouTube), upload, job creation, and starts `ffmpeg`.
- `frontend/` — Minimal React dashboard to upload videos, create jobs, and start pushes.
- `Dockerfile` — Debian-based image with `ffmpeg` and Node installed.
- `.env.example` — environment variables you must set.
- `deploy.sh` — helpful script with `gcloud` commands to deploy to Cloud Run.
- `.github/workflows/scheduler.yml` — sample GitHub Actions cron trigger.

---

## Quick user-friendly steps (copy-paste friendly)

### 1) Prepare
- Install Docker and (optionally) Google Cloud SDK (`gcloud`).
- Create a Google Cloud Project, enable **Cloud Run** and **YouTube Data API**.
- Create OAuth Client (Web application) in Google Cloud Console. Set redirect URI to:
  - `https://YOUR_CLOUD_RUN_URL/api/oauth2callback`
  - or `http://localhost:8080/api/oauth2callback` for local testing.

### 2) Fill environment file
Copy `.env.example` to `.env` and fill values.

### 3) Build & run locally (optional)
```bash
# from repo root
docker build -t autolive-suite:latest .
docker run --env-file .env -p 8080:8080 autolive-suite:latest
# open http://localhost:8080
```

### 4) Deploy to Cloud Run (one-shot)
If you have `gcloud` configured:
```bash
bash deploy.sh
# follow prompts or edit deploy.sh with your PROJECT_ID and REGION
```

### 5) Auth & Usage
- Open the URL, click **Connect YouTube** and complete OAuth (consent).
- Upload an mp4, add RTMP targets (one per line: `rtmp://a.rtmp.youtube.com/live2/STREAM_KEY`), create job, then start push.
- Use the scheduler (GitHub Actions or Cloud Scheduler) to call `/api/create-and-push` on schedule.

---

## Important reminders
- Cloud Run has free tier but streaming uses CPU & bandwidth: long/multi-HD streams may incur cost.
- Store OAuth refresh tokens and stream keys securely in production (Secret Manager).
- TikTok may require special access or Live Producer enabled on the account to get RTMP keys.

If you want, I can:
- Deploy the container for you (I will provide exact gcloud commands tailored to your project) OR
- Walk you step-by-step with screenshots (copy-paste commands) to deploy to Cloud Run.

