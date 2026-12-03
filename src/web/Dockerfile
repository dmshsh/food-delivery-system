# The website. Next.js builds it, then serves it.
FROM node:22-alpine AS build
WORKDIR /repo

COPY package.json package-lock.json ./
COPY src/api/package.json src/api/
COPY src/web/package.json src/web/
RUN npm ci --workspace src/web --include-workspace-root

COPY src/web src/web
# Next.js evaluates rewrites() during `next build` and bakes the destination into
# .next/routes-manifest.json, so the API address must be known here, not only at runtime.
ARG API_URL=http://api:3001
ENV API_URL=$API_URL
RUN npm run build --workspace src/web

# ---------------------------------------------------------------- runtime
FROM node:22-alpine AS runtime
WORKDIR /repo
ENV NODE_ENV=production

COPY package.json package-lock.json ./
COPY src/web/package.json src/web/
RUN npm ci --omit=dev --workspace src/web --include-workspace-root && npm cache clean --force

COPY --from=build /repo/src/web/.next src/web/.next
COPY src/web/next.config.mjs src/web/

USER node
EXPOSE 3000

WORKDIR /repo/src/web
CMD ["npx", "next", "start"]
