# Enterprise Express.js Backend Architecture Guidelines

This document defines the standard folder structure, layered architecture, dependencies, and engineering conventions for our Express.js, MySQL, and static web backend service.

---

## 1. Architectural Overview

This project follows a **Feature-Modular, Layered Architecture** (`Routes -> Controller -> Service -> Repository`). 

### Core Design Goals
* **Separation of Concerns:** HTTP transport logic, business rules, and raw MySQL queries are strictly isolated.
* **Domain Scalability:** Features are grouped by business domain (`src/modules/`) rather than technical file type, enabling teams to work independently without merge conflicts.
* **Testability:** Express application configuration (`app.js`) is decoupled from network/infrastructure startup (`server.js`).

---

## 2. Project Directory Structure

```text
enterprise-api-service/
├── public/                         # Static web portal (Admin UI, HTML, CSS, client JS)
│   ├── index.html
│   ├── css/
│   │   └── style.css
│   └── js/
│       └── main.js
├── database/                       # SQL schemas, migrations & seed scripts
│   ├── schema.sql                  # CREATE TABLE DDL statements
│   └── seed.sql                    # Initial seed data
├── logs/                           # Auto-generated Winston log files (gitignored)
│   ├── combined.log
│   └── error.log
├── src/
│   ├── config/                     # Global configuration & external connections
│   │   ├── db.js                   # MySQL2 connection pool
│   │   ├── env.js                  # Environment variable loader & validation
│   │   └── logger.js               # Winston structured logger configuration
│   ├── middlewares/                # Global cross-cutting Express middlewares
│   │   ├── auth.middleware.js      # JWT authentication & RBAC authorization
│   │   ├── error.middleware.js     # Centralized error handler
│   │   ├── rateLimit.middleware.js # API rate limiting
│   │   └── validate.middleware.js  # Zod request validation middleware
│   ├── modules/                    # Feature-based business domains
│   │   ├── auth/
│   │   │   ├── auth.routes.js
│   │   │   ├── auth.controller.js
│   │   │   ├── auth.service.js
│   │   │   └── auth.schema.js
│   │   └── users/                  # Reference CRUD module pattern
│   │       ├── user.routes.js      # Route definitions & middleware binding
│   │       ├── user.controller.js  # HTTP req/res handling
│   │       ├── user.service.js     # Business logic & domain rules
│   │       ├── user.repository.js  # Parameterized MySQL queries
│   │       └── user.schema.js      # Zod input validation schemas
│   ├── routes/                     # Central API versioned router aggregator
│   │   └── v1/
│   │       └── index.js            # Mounts all module routers under /api/v1
│   ├── utils/                      # Shared utility classes & helpers
│   │   ├── ApiError.js             # Custom operational HTTP error class
│   │   └── ApiResponse.js          # Standardized JSON response wrapper
│   ├── app.js                      # Express app setup (middlewares, static site, routes)
│   └── server.js                   # Entry point (DB connection check, port binding, shutdown)
├── .env                            # Local environment secrets (gitignored)
├── .env.example                    # Environment variable template (tracked in Git)
├── .gitignore                      # Git ignore rules
└── package.json                    # Project metadata, dependencies, and scripts
```

---

## 3. Layer Responsibilities & Request Lifecycle

Every REST API request flows strictly downward through four distinct layers:

```text
HTTP Request
   │
   ▼
1. Routes (*.routes.js)         ──► Defines endpoints, runs auth & Zod validation middlewares
   │
   ▼
2. Controller (*.controller.js) ──► Extracts req.body/params/query; sends standardized ApiResponse
   │
   ▼
3. Service (*.service.js)       ──► Enforces business rules, password hashing, cross-module calls
   │
   ▼
4. Repository (*.repository.js) ──► Executes parameterized SQL queries via mysql2 pool
   │
   ▼
MySQL Database
```

### Strict Layer Rules
1. **Routes (`*.routes.js`):** Must only map HTTP verbs/paths to middlewares and controller methods.
2. **Controllers (`*.controller.js`):** Must remain thin. **Zero SQL queries** and **zero business logic** are permitted in controllers.
3. **Services (`*.service.js`):** Must never inspect Express `req` or `res` objects directly. They accept plain JavaScript arguments and return plain objects or throw `ApiError`.
4. **Repositories (`*.repository.js`):** Must always use parameterized queries (`pool.execute('SELECT * FROM users WHERE id = ?', [id])`) to prevent SQL injection.

---

## 4. Separation of `app.js` and `server.js`

* **`src/app.js`:** Configures security (`helmet`, `cors`), request logging (`morgan`), body parsers, static file serving (`express.static('public')`), versioned API routes (`/api/v1`), health checks (`/health`), and the global error handler. It **never** calls `app.listen()`.
* **`src/server.js`:** Imports `app.js`, verifies the MySQL connection pool before accepting traffic, binds to `process.env.PORT`, and handles `SIGTERM`/`SIGINT` signals for graceful shutdowns.

---

## 5. Cross-Module Communication Rules

1. **Service-to-Service Only:** If Module A (e.g., `orders`) needs data from Module B (e.g., `users`), `order.service.js` must call `userService.getUserById()`. Never import another module's `*.repository.js` directly.
2. **The 3-File Rule:** Keep domain-specific helpers inside their respective module folder. Only promote utilities or middlewares to `src/utils/` or `src/middlewares/` once **two or more modules** require them.

---

## 6. Technology Stack & Dependencies

### Production Dependencies
| Package | Purpose |
| :--- | :--- |
| `express` | Core web framework for REST APIs and static file serving |
| `mysql2` | Promise-based MySQL driver with connection pooling |
| `dotenv` | Environment variable management |
| `zod` | Schema-based request payload validation |
| `helmet` | HTTP security headers |
| `cors` | Cross-Origin Resource Sharing control |
| `express-rate-limit` | Brute-force and rate-limit protection |
| `jsonwebtoken` | Stateless JWT authentication |
| `bcrypt` | Secure password hashing |
| `winston` | Structured file and console application logging |
| `morgan` | HTTP access logging |

### Development Dependencies & Scripts
* **Packages:** `nodemon`, `eslint`, `prettier`
* **Scripts (`package.json`):**
  * `npm run dev` — Runs `nodemon --watch src --watch .env src/server.js` for live reloading during development.
  * `npm start` — Runs `node src/server.js` for production.

---

## 7. Adding a New Feature Module (Checklist)

When introducing a new domain entity (e.g., `products`):
1. Create `src/modules/products/` with:
   * `product.schema.js`
   * `product.repository.js`
   * `product.service.js`
   * `product.controller.js`
   * `product.routes.js`
2. Add the table DDL to `database/schema.sql`.
3. Register the router in `src/routes/v1/index.js`:
   ```javascript
   router.use('/products', productRoutes);
   ```