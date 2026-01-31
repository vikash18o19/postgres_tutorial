# =========================================================================================
# EDUCATIONAL DOCKERFILE FOR POSTGRESQL
# =========================================================================================
# This file is used to build a custom Docker image based on the official PostgreSQL image.
# Even if you can just use the 'image' key in docker-compose, using a Dockerfile allows
# you to bundle configuration files, scripts, and extensions directly into the image.
# =========================================================================================

# 1. Base Image
# -------------
# We start from the official postgres image.
# '16-alpine' means version 16 of Postgres, running on Alpine Linux.
# Alpine is a very lightweight Linux distribution, making the image smaller and faster to download.
FROM postgres:16-alpine

# 2. Metadata (Optional but good practice)
# ----------------------------------------
LABEL maintainer="Your Name <your.email@example.com>"
LABEL description="A custom educational PostgreSQL image with pre-packaged config and init scripts."

# 3. Custom Configuration
# -----------------------
# Postgres looks for configuration files in specific locations.
# We copy our custom config file into the container.
# The destination path is standard for Postgres to include config files.
# COPY <source_on_host> <destination_in_container>
COPY config/postgresql.conf /etc/postgresql/postgresql.conf

# 4. Initialization Scripts
# -------------------------
# The official Postgres image automagically runs any .sql, .sh, or .sql.gz files
# found in /docker-entrypoint-initdb.d/ when the container starts *for the first time*.
# This is perfect for setting up schemas, creating users, or seeding data.
COPY init-scripts/ /docker-entrypoint-initdb.d/

# 5. Command
# ----------
# We override the default command to ensure our custom config file is used.
# The entrypoint script of the base image will handle starting the server,
# but we pass arguments to the postgres daemon itself.
# "-c" sets a runtime parameter. config_file tells it where our config is.
CMD ["postgres", "-c", "config_file=/etc/postgresql/postgresql.conf"]
