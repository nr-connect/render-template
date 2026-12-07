FROM ghcr.io/nr-connect/node-red:latest

USER root

# Pre-install FlowFuse Dashboard 2.0 into /usr/src/node-red so Render's
# ephemeral filesystem does not re-run npm install on every cold start.
RUN npm install --omit=dev --no-audit --no-fund --prefix /usr/src/node-red @flowfuse/node-red-dashboard \
  && npm cache clean --force

USER node-red
