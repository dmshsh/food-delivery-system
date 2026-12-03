# The API, built once and run from the compiled output.
#
# Two stages on purpose: the first needs the TypeScript sources, the compiler
# and every development package; the second needs none of them. What ships is
# the compiled JavaScript, the runtime packages and the SQL schema the server
# applies at start-up.
FROM node:22-alpine AS build
WORKDIR /repo

# Only the manifests first, so a change to the source does not throw away the
# cached install of the packages.
COPY package.json package-lock.json ./
COPY src/api/package.json src/api/
COPY src/web/package.json src/web/
RUN npm ci --workspace src/api --include-workspace-root

COPY src/api src/api
RUN npm run build --workspace src/api

# ---------------------------------------------------------------- runtime
FROM node:22-alpine AS runtime
WORKDIR /repo
ENV NODE_ENV=production

COPY package.json package-lock.json ./
COPY src/api/package.json src/api/
RUN npm ci --omit=dev --workspace src/api --include-workspace-root && npm cache clean --force

COPY --from=build /repo/src/api/dist src/api/dist
# Read at start-up: the server applies the schema itself, so it has to travel with it.
COPY src/api/sql src/api/sql
# Demo records, read once when the database has no users yet.
COPY seed seed

# Not root: a process that is broken into should not own the filesystem it runs on.
USER node
EXPOSE 3001

# The container is unhealthy when the database is unreachable, not merely when
# the process has died: an API that cannot read anything is of no use in a pool.
HEALTHCHECK --interval=15s --timeout=5s --start-period=20s --retries=3 \
  CMD node -e "fetch('http://127.0.0.1:3001/api/health').then(r=>process.exit(r.ok?0:1)).catch(()=>process.exit(1))"

WORKDIR /repo/src/api
CMD ["node", "dist/main.js"]
