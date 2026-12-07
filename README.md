# NR Connect — Render Free-Tier Template

One-click temporary Node-RED + FlowFuse Dashboard 2.0 test instance connected via [NR Connect](https://app.nr-connect.com).

## What's Included

- Official [`ghcr.io/nr-connect/node-red:latest`](https://github.com/nr-connect/node-red) image with `@nr-connect/node-red` and `cloudflared` pre-installed
- Pre-installed `@flowfuse/node-red-dashboard` (Dashboard 2.0) baked into `/usr/src/node-red` for fast cold starts
- Starter demo flow (`NR_CONNECT_STARTER_FLOW=true`) with Dashboard 2.0 pages, the `ui-nr-connect-profile` widget, and `nr-connect-notify` test triggers
- Direct public access locked down (`NR_CONNECT_REQUIRE_SECURE_ACCESS=true`), with `/healthz` exposed solely for Render health checks (`NR_CONNECT_HEALTH_PATH=/healthz`)

## Deploy

1. In [app.nr-connect.com](https://app.nr-connect.com), create an instance (keep local port `1880`) and copy your connection code (`nrc_...`).
2. Click **Deploy to Render** (`https://render.com/deploy?repo=https://github.com/nr-connect/render-template`).
3. Paste your connection code into `NR_CONNECT_TOKEN` when prompted and click **Apply**.
4. Wait ~2 minutes for Render to build and boot the container; your test instance will connect automatically in NR Connect.

## Free-Tier Limitations

- **Ephemeral filesystem:** Render free web services do not support persistent disks. Any flow edits you make will reset back to the starter demo when the container spins down or restarts.
- **15-minute idle sleep:** Render spins down free services after 15 minutes with no inbound traffic to `*.onrender.com`. Waking takes ~1 minute; NR Connect automatically detects your `*.onrender.com` URL so you can wake it from the portal or enable **Keep Awake** in Instance Settings.
- **Free workspace hours:** Render includes 750 free instance hours/month per workspace. Delete the service in Render (or leave Keep Awake off) when you finish testing.
