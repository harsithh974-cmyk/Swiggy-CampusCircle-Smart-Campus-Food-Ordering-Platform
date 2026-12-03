# Swiggy CampusCircle
### *"One Campus. One Food Circle. Better Prices."*

**Swiggy CampusCircle** is a prototype built for the **Swiggy College Innovation Competition 2026–27**. It enables Indian college students to coordinate group food orders around short campus break windows, invite friends via QR codes or shareable codes, receive AI-powered budget & group preference meal recommendations, unlock threshold-based restaurant offers, and collect food together at approved campus pickup points.

---

## Architecture & Tech Stack

- **Frontend (`/frontend`)**: React 18, Vite, TypeScript, Tailwind CSS, Lucide React, React Router, Recharts, `qrcode.react`
- **Backend (`/backend`)**: Java Spring Boot 2.7.18, Spring Web, Spring Data JPA, Spring Security (Stateless JWT + BCrypt), Validation
- **Database (`/database`)**: MySQL 8.0 (`schema.sql`, `seed.sql`) + zero-config H2 `MODE=MySQL` demo profile
- **Integration**: Dedicated `SwiggyMcpService` targeting Swiggy Food MCP (`https://mcp.swiggy.com/food`, JSON-RPC 2.0 over Streamable HTTP + OAuth 2.1 Bearer) with automatic demo fallback & integration logging

---

## Quick Start

### 1. Run Backend (Spring Boot)

**Option A — Zero-Config Demo Mode (H2 MySQL Compatibility Mode):**
```bash
cd backend
mvn spring-boot:run
```

**Option B — MySQL 8.0 Mode:**
1. Execute `database/schema.sql` and `database/seed.sql` in MySQL 8.0.
2. Set `DB_USERNAME` and `DB_PASSWORD` (see `.env.example`) and run:
```bash
cd backend
mvn spring-boot:run -Dspring-boot.run.profiles=mysql
```

Backend runs on `http://localhost:8080`.

### 2. Run Frontend (React + Vite)
```bash
cd frontend
npm install
npm run dev
```
Frontend runs on `http://localhost:5173` (proxies `/api` to `http://localhost:8080`).

---

## Demo Account Credentials (Password: `Campus@2026`)

> **Notice:** Demo accounts and sample college emails do not verify live institutional enrollment.

| Role | Email | Purpose |
|---|---|---|
| Student A (Host) | `aarav.student@vsb.edu.in` | Create Food Circles, manage own items, checkout |
| Student B (Veg) | `priya.student@vsb.edu.in` | Join circle, select veg items |
| Student C (Non-Veg) | `karthik.student@vsb.edu.in` | Join circle, select non-veg items |
| Student D (Veg) | `divya.student@vsb.edu.in` | Join circle, test group thresholds |
| Restaurant Partner (Campus Bites) | `partner.campusbites@swiggy-demo.in` | Menu management, incoming group orders, status updates |
| Restaurant Partner (South Spice) | `partner.southspice@swiggy-demo.in` | Incoming orders & sales analytics |
| Campus Admin (VSB Karur) | `campusadmin@vsb.edu.in` | Approve/toggle campus pickup points, aggregate analytics |
| Platform Admin | `admin@campuscircle.demo` | Group thresholds, campuses, KPIs, Swiggy MCP monitor |

---

## Swiggy MCP Integration

See [docs/MCP_INTEGRATION.md](docs/MCP_INTEGRATION.md) for the tool mapping, OAuth 2.1 configuration (`SWIGGY_MCP_TOKEN`), error/timeout handling, and the `mcp_integration_logs` diagnostic feed (`ACTUAL_MCP`, `DEMO_FALLBACK`, `ERROR`).

## API Reference

See [docs/API.md](docs/API.md) for all REST endpoints and role permissions.
