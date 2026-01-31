# Educational Dockerized PostgreSQL Server

This project provides a production-ready, fully documented environment for running PostgreSQL using Docker. Unlike standard templates, every file in this repository is heavily commented to serve as a learning resource.

## 📂 Project Structure

```
postgres_server/
├── config/
│   └── postgresql.conf      # Custom Postgres runtime configuration (Tuning, Logging, etc.)
├── init-scripts/
│   └── 01-init.sql          # SQL script that runs on first startup (Schema, Data, Roles)
├── .env                     # (Optional) Environment variables (not committed for security)
├── docker-compose.yml       # Defines the Postgres service, networks, and volumes
├── Dockerfile               # Builds the custom image with config/scripts baked in
└── README.md                # You are here!
```

## 🚀 Getting Started

### Prerequisites
- Docker Engine installed (Desktop or Engine)
- Docker Compose (usually included with Docker Desktop)

### Running the Server

1. **Build and Start**:
   Open your terminal in this directory and run:
   ```bash
   docker-compose up -d --build
   ```
   - `-d`: Detached mode (runs in background)
   - `--build`: Forces rebuilding the image (ensures changes to config/scripts are picked up)

2. **Check Logs**:
   To ensure everything started correctly and see the init script output:
   ```bash
   docker-compose logs -f db
   ```
   *Press `Ctrl+C` to exit logs.*

3. **Stop the Server**:
   ```bash
   docker-compose down
   ```
   *Note: Data persists in the docker volume even after `down`.*

## 🔌 Connecting to the Database

You can connect using any PostgreSQL client (DBeaver, PgAdmin, TablePlus) or the command line.

**Connection Details:**
- **Host**: `localhost`
- **Port**: `5432`
- **User**: `admin` (defined in `docker-compose.yml`)
- **Password**: `password123` (defined in `docker-compose.yml`)
- **Database**: `myapplication`

### Connecting via Command Line (inside Docker)
To verify the database directly without installing a local client:

```bash
# Enter the container
docker exec -it educational_postgres_container psql -U admin -d myapplication
```

Once inside `psql`, try querying the seeded data:
```sql
SELECT * FROM educational_schema.users;
```

## 📚 What to Learn Here?

- **`docker-compose.yml`**: Learn how to persist data with volumes, expose ports, and set environment variables.
- **`Dockerfile`**: Learn how to modify the official image to include your own configs.
- **`config/postgresql.conf`**: Learn about key memory settings like `shared_buffers` and `work_mem`.
- **`init-scripts/01-init.sql`**: Learn how to automatically seed your database with schemas, tables, and users on startup.
