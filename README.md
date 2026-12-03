# Food Delivery System

| | |
|---|---|
| Lecture time | Friday 13:00–16:00 |
| Group number and name | Friday 13:00–16:00 lecture group |
| Team number | 45 |
| Project name | Food Delivery System |
| Live demo | https://food-delivery-841j.onrender.com (free plan: the first visit after a pause can take up to a minute) |

| Student ID | GitHub username | My contribution |
|---|---|---|
| 24B030317 | [ttaermy](https://github.com/ttaermy) | Requirements report and summary rating; language as a registration field, repeat order, search and filters in order history; group order with a split bill, order page after checkout, nutrition advice |
| 24B031633 | [alpewa19](https://github.com/alpewa19) | Frontend: first web client (menu, register, checkout, orders); drag and drop, bonus page, feedback form and admin panel UI; three languages, mobile layout, profile page; dish search by calories and ingredients, skeletons and empty states, dark theme; Docker build fix, group-order fix, deployment and end-term documentation |
| 24B031640 | [dmshsh](https://github.com/dmshsh) | Backend and database: NestJS API, PostgreSQL schema, tables and endpoints for drag and drop, bonuses, feedback and admin panel; reports with CSV, health endpoint, Docker images and production compose; accounting chart and numbered SQL migrations |
| 24B031827 | [aljax1](https://github.com/aljax1) | Security: sign-in attempt limit and account lock, security journal; password reset and change, IP blocking with the admin "Addresses" tab; four-digit delivery confirmation code |
| 24B031859 | [kussan000](https://github.com/kussan000) | Testing: unit, database and end-to-end tests and the test report; uniqueness rules for email, phone and dish name; concurrency tests that found and fixed three bugs |

Contributions follow the weekly task tables of the team (see [docs/iterations](docs/iterations)).

## What the system does

An online ordering system for one restaurant (a campus canteen). A customer browses the menu, filters
dishes by calories, budget and ingredients, builds a cart (alone or as a group with a split bill),
pays through a simulated payment step and follows the order until delivery. The kitchen moves orders
through their statuses, the accountant sees reports and a chart, and the administrator manages the
menu, users and security. Money is not real and all data is synthetic.

Roles: **customer**, **kitchen**, **accountant**, **administrator**.

Stack: Next.js 14 + React + TypeScript + Redux Toolkit + Tailwind (website), NestJS 10 (API),
PostgreSQL 16, Docker.

```
.
├─ src/
│  ├─ api/        NestJS API: auth, menu, orders, payments, reports, admin, security
│  │  ├─ sql/migrations/   numbered SQL migrations, applied at start-up
│  │  └─ test/             unit, database and end-to-end tests
│  └─ web/        Next.js website (pages in src/web/src/app)
├─ seed/          demo data (users, customers, menu) loaded into an empty database
├─ docs/          aim and objectives, competitors, SWOT, diagrams, requirements and test reports
├─ scripts/       start script for the single-container deployment
├─ Dockerfile     single container for hosting (Render)
├─ render.yaml    Render Blueprint: database + web service
├─ docker-compose.yml       PostgreSQL for development
├─ docker-compose.prod.yml  three containers (db, api, web) for your own server
├─ .env.example   environment variables (no real values)
└─ AI_USAGE.md    how AI tools were used and what we checked
```

## Demo components

| Component | Status | Where |
|---|---|---|
| 5+ functions | Works | Registration and sign-in; menu with cart; checkout with simulated payment and retry without duplicates; kitchen board with drag and drop; group order with split bill; bonus points; reviews; delivery confirmation code; password reset; reports with CSV and a chart |
| Multi-language | Works | English, Russian and Kazakh on every page, chosen at registration and saved in the account: [`src/web/src/i18n`](src/web/src/i18n) |
| Search | Works | Menu search by ingredient, calorie limit, budget and labels ([`src/web/src/app/page.tsx`](src/web/src/app/page.tsx), `GET /api/menu?search=…`); order history search by dish, address, comment and number with status and date filters ([`src/web/src/app/orders/page.tsx`](src/web/src/app/orders/page.tsx)) |
| Admin panel | Works | `/admin`: overview, menu editor with drag and drop and nutrition, users and roles, security journal, blocked addresses, reviews: [`src/web/src/app/admin`](src/web/src/app/admin), [`src/api/src/admin`](src/api/src/admin) |

## How to run

You need **Node.js 22+** and **Docker** (Docker Desktop on macOS/Windows).

### Option 1 — everything in Docker (closest to a server)

```sh
cp .env.example .env                     # then put a long random JWT_SECRET into .env:
openssl rand -base64 48                  # copy the output into JWT_SECRET=
docker compose -f docker-compose.prod.yml up -d --build
```

Open http://localhost:3000. Stop with `docker compose -f docker-compose.prod.yml down`
(add `-v` to delete the database and start again from the demo data).

### Option 2 — development (three terminals)

```sh
npm install           # once, in the repository root
npm run db:up         # PostgreSQL in Docker on port 5433
npm run dev:api       # API on http://localhost:3001 — applies migrations and loads seed/ on first start
npm run dev:web       # website on http://localhost:3000
```

The API reads `src/api/.env` if you need to change defaults (see `src/api/.env.example`).

### Demo accounts

Password for every demo account: `StudentDemo123!` (demo data only, not a real password).

| Role | Email |
|---|---|
| Customer | `alice@example.test`, `bob@example.test` |
| Kitchen | `kitchen@example.test` |
| Accountant | `accounts@example.test` |
| Administrator | `admin@example.test` |

Registration on the site always creates a customer.

### Tests

```sh
npm run db:migrate -w src/api                                           # with DATABASE_URL set
DATABASE_URL=postgres://food:food@localhost:5433/food_delivery npm test  # 110 unit and database tests
npm run test:e2e                                                        # 109 end-to-end checks, API must be running
npm test -w src/web                                                     # 4 cart tests for the website
```

The database tests expect a migrated database with the demo data (start the API once).
Details: [docs/test-report.md](docs/test-report.md).

## Deployment

The repository contains a [Render Blueprint](render.yaml): a free PostgreSQL database and one web
service built from the root [`Dockerfile`](Dockerfile), where the API and the website run in one
container. `JWT_SECRET` is generated by Render and is not stored in the repository.

Live: https://food-delivery-841j.onrender.com. The service was created from this public repository,
so a new commit is deployed with **Manual Deploy → Deploy latest commit** in the Render dashboard
(automatic deploys need the repository owner to connect it to Render).

Free-plan limits: the service sleeps after about 15 minutes without visits (the first request then
takes up to a minute), and the free database expires 30 days after it is created.

## Documents

- [Aim and objectives](docs/aim-and-objectives.md)
- [Competitor analysis](docs/competitor-analysis.md)
- [SWOT](docs/swot.md)
- [Use-case diagram](docs/diagrams/use-case.md) · [ER diagram](docs/diagrams/er-diagram.md) · [Architecture](docs/diagrams/architecture.md)
- [Requirements report](docs/requirements-report.md) · [Test report](docs/test-report.md)
- Weekly iterations: [2](docs/iterations/readme2.md), [3](docs/iterations/readme3.md), [4](docs/iterations/readme4.md)
- [AI usage](AI_USAGE.md)

## Known limits

One restaurant; payment is a simulation; no real couriers. Reset links are written to the server log
because there is no mail server. For public use the system would still need a real mail service and an
external security review.
