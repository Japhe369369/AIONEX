# =============================================
# AIONEX PostgreSQL Dockerfile
# =============================================

FROM postgres:15-alpine

# Set environment variables
ENV POSTGRES_USER=postgres
ENV POSTGRES_PASSWORD=postgres
ENV POSTGRES_DB=aionex
ENV POSTGRES_INITDB_ARGS="--encoding=UTF-8 --locale=en_US.UTF-8"

# Copy custom configuration
COPY conf/postgresql.conf /etc/postgresql/postgresql.conf
COPY conf/pg_hba.conf /etc/postgresql/pg_hba.conf

# Copy initialization scripts
COPY init/*.sql /docker-entrypoint-initdb.d/

# Expose port
EXPOSE 5432

# Run PostgreSQL with custom config
CMD ["postgres", "-c", "config_file=/etc/postgresql/postgresql.conf"]
