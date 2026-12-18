# 🗄️ RegalCinema Database

PostgreSQL schema definitions and seed data for the **RegalCinema** 🎬 vintage singleplex microservices platform.

## 🧩 Schema Organization

Scripts are numbered for ordered initialization (e.g., via PostgreSQL `/docker-entrypoint-initdb.d/`):

| File | Description |
| :--- | :--- |
| `01_schemas.sql` | 🏛️ Creates isolated service schemas (`auth`, `catalog`, `wallet`, `booking`) |
| `02_auth_tables.sql` | 🔐 User accounts and authentication tables |
| `03_catalog_tables.sql` | 🎞️ Movies, auditorium seats (150-seat single screen), and showtimes |
| `04_wallet_tables.sql` | 💳 User wallets and transaction ledger tables |
| `05_booking_tables.sql` | 🎟️ Seat locks and confirmed ticket booking tables |
| `06_seed_data.sql` | 🌱 Seeds 150 seats, featured movie, and initial showtime schedule |

## 🐳 Usage with PostgreSQL / Docker

Mount this directory into `/docker-entrypoint-initdb.d` on a fresh PostgreSQL container:

```bash
docker run -d \
  --name regalcinema-postgres \
  -e POSTGRES_USER=regalcinema_user \
  -e POSTGRES_PASSWORD=regalcinema_password \
  -e POSTGRES_DB=regal_cinema \
  -v $(pwd):/docker-entrypoint-initdb.d \
  -p 5432:5432 \
  postgres:16-alpine
```
