# Architecture

![Architecture](architecture.png)

The browser talks only to the website. Next.js forwards every `/api/*` request to the NestJS API, so the
login cookie stays first-party (`httpOnly`, `SameSite=Strict`) and no CORS is needed. The API is the only
part that talks to PostgreSQL; it applies the numbered migrations at start-up and loads `seed/` into an
empty database.

Deployment: three containers on your own server (`docker-compose.prod.yml`), or one container with both
processes on Render (`Dockerfile`, `render.yaml`).
