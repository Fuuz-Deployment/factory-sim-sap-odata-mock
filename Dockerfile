# The simulator's image. Build context is the repo root:   docker build -t plant-sim-sap-odata-mock .
# (docker compose up --build does this; the release workflow builds it for amd64 and arm64.)

# build on the runner's own platform: the output is plain JS (prebuilt native addons ship for every arch), and
# running npm under QEMU for arm64 crashes with "Illegal instruction"
FROM --platform=$BUILDPLATFORM node:22-alpine AS build
WORKDIR /app
# the SAP ECC simulator's engine (seed + BAPIs, a dev dependency from its repo) makes the data at build time
COPY package.json package-lock.json ./
RUN npm ci --no-audit --no-fund
COPY . .
RUN node tools/make-mockdata.mjs && npm prune --omit=dev --no-audit --no-fund

FROM node:22-alpine
# the release this image belongs to (the release workflow passes it); the page header shows it
ARG SIM_VERSION=
ENV SIM_VERSION=${SIM_VERSION}
ENV NODE_ENV=production PORT=8000
WORKDIR /app
COPY --from=build /app/package.json ./
COPY --from=build /app/node_modules ./node_modules
COPY --from=build /app/src ./src
COPY --from=build /app/service ./service
COPY --from=build /app/data ./data
COPY --from=build /app/NOTICE ./NOTICE
USER node
# 8000 = the ICM HTTP port of instance 00, where SAP Gateway serves /sap/opu/odata
EXPOSE 8000
HEALTHCHECK --interval=15s --timeout=3s --start-period=10s CMD wget -qO- http://127.0.0.1:8000/health >/dev/null || exit 1
CMD ["node", "src/server.mjs"]
