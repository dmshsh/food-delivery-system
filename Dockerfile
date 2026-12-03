# One container for a hosted demo (Render free tier): the API and the website
# run side by side, and only the website is exposed on $PORT.
#
# The three-container setup in docker-compose.prod.yml is still the way to run
# it on a server of your own. A free hosting plan gives one public web service,
# so here the API listens on 127.0.0.1:3001 inside the same container and the
# website forwards /api/* to it - the browser still talks to a single origin.

FROM node:22-alpine AS build
WORKDIR /repo
COPY package.json package-lock.json ./
COPY src/api/package.json src/api/
COPY src/web/package.json src/web/
RUN npm ci --include-workspace-root

COPY src/api src/api
COPY src/web src/web
RUN npm run build --workspace src/api
# Next.js writes the rewrite target into the build, so it must be known here.
ENV API_URL=http://127.0.0.1:3001
RUN npm run build --workspace src/web

# ---------------------------------------------------------------- runtime
FROM node:22-alpine AS runtime
WORKDIR /repo
ENV NODE_ENV=production
COPY package.json package-lock.json ./
COPY src/api/package.json src/api/
COPY src/web/package.json src/web/
RUN npm ci --omit=dev --include-workspace-root && npm cache clean --force

COPY --from=build /repo/src/api/dist src/api/dist
COPY src/api/sql src/api/sql
COPY --from=build /repo/src/web/.next src/web/.next
COPY src/web/next.config.mjs src/web/
COPY seed seed
COPY scripts/start-all.mjs scripts/start-all.mjs

USER node
EXPOSE 3000
CMD ["node", "scripts/start-all.mjs"]
