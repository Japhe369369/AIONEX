# AIONEX Database Migrations

## Overview

This directory contains all database migrations for the AIONEX project.

## Migration Files

| File | Description | Date |
|------|-------------|------|
| 001_initial_schema.sql | Initial database schema | 2026-07-20 |

## Creating a New Migration

1. Copy the template:
   \\\ash
   cp database/migrations/template.sql database/migrations/002_migration_name.sql
   \\\

2. Edit the migration file with your changes

3. Run migrations:
   \\\ash
   psql -U aionex_user -d aionex_db -f database/migrations/002_migration_name.sql
   \\\

## Migration Conventions

- Files should be numbered sequentially: 001_, 002_, etc.
- Each migration should be idempotent (can be run multiple times safely)
- Include both UP and DOWN migrations
- Test migrations before committing

## Running Migrations

\\\ash
# Run all migrations
for file in database/migrations/*.sql; do
    psql -U aionex_user -d aionex_db -f src/config/database.config.ts
done
\\\

## Rollback

To rollback a migration, use the DOWN section of the migration file.

## Notes

- Always backup the database before running migrations in production
- Test migrations in development environment first
- Keep migrations small and focused on a single change
