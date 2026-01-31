-- =========================================================================================
-- EDUCATIONAL INIT SCRIPT (01-init.sql)
-- =========================================================================================
-- This script runs automatically when the container starts for the very first time.
-- It's placed in /docker-entrypoint-initdb.d/ inside the container.
--
-- Use this for:
-- 1. Creating Database Schemas
-- 2. Creating Roles/Users
-- 3. Setting up permissions
-- 4. Seeding initial data for testing
-- =========================================================================================

-- 1. Create a Schema
-- ------------------
-- Schemas are like folders within a database to organize tables.
-- The default schema is 'public'.
CREATE SCHEMA IF NOT EXISTS educational_schema;

-- 2. Create a Table
-- -----------------
-- We create a simple users table to demonstrate data types.
-- SERIAL: Auto-incrementing integer (1, 2, 3...)
-- VARCHAR(n): Variable length string up to n chars.
-- TIMESTAMP: Date and time.
CREATE TABLE educational_schema.users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 3. Insert specific/seeded Data
-- ---------------------
-- Populate the table with some starter data.
INSERT INTO educational_schema.users (username, email) VALUES 
('learning_user', 'learner@example.com'),
('admin_user', 'admin@example.com'),
('test_dev', 'dev@example.com');

-- 4. Create a dedicated Role (Best Practice)
-- ------------------------------------------
-- Avoid using the superuser (postgres/admin) for your application connection.
-- Create a strictly scoped user.
CREATE USER app_user WITH PASSWORD 'secure_password';

-- Grant connection to the database (if needed, usually public has connect)
-- GRANT CONNECT ON DATABASE myapplication TO app_user;

-- Grant usage on the specific schema
GRANT USAGE ON SCHEMA educational_schema TO app_user;

-- Grant select/insert/update/delete on all tables in that schema
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA educational_schema TO app_user;

-- Ensure future tables created in this schema also get these permissions
ALTER DEFAULT PRIVILEGES IN SCHEMA educational_schema GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO app_user;

-- Grant permission to use the sequence (for the SERIAL ID)
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA educational_schema TO app_user;

-- =========================================================================================
-- End of Init Script
-- =========================================================================================
