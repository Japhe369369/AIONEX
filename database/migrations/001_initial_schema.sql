-- =============================================
-- Migration: initial_schema
-- Date: 2026-07-19
-- Author: AIONEX Team
-- Description: Initial database schema creation
-- =============================================

-- Up migration
BEGIN;

-- Create all tables from schema
\i ../schema/schema.sql

-- Insert default system settings
INSERT INTO system_settings (key, value, description, category, is_public) VALUES
    ('app.name', '"AIONEX"', 'Application name', 'app', true),
    ('app.version', '"1.0.0"', 'Application version', 'app', true),
    ('app.environment', '"development"', 'Application environment', 'app', false),
    ('auth.jwt_expiry', '"7d"', 'JWT token expiry time', 'auth', false),
    ('auth.max_login_attempts', '5', 'Maximum login attempts before lockout', 'auth', false),
    ('auth.lockout_duration', '900', 'Lockout duration in seconds', 'auth', false),
    ('ai.default_model', '"gpt-3.5-turbo"', 'Default AI model', 'ai', true),
    ('ai.max_tokens', '2048', 'Maximum tokens for AI responses', 'ai', false),
    ('notifications.email_enabled', 'true', 'Enable email notifications', 'notifications', true),
    ('notifications.push_enabled', 'true', 'Enable push notifications', 'notifications', true),
    ('storage.max_file_size', '10485760', 'Maximum file size in bytes (10MB)', 'storage', false),
    ('storage.allowed_file_types', '["jpg","png","pdf","docx","xlsx"]', 'Allowed file types', 'storage', false);

-- Insert default roles
INSERT INTO user_roles (id, user_id, role) VALUES
    (uuid_generate_v4(), NULL, 'admin'),
    (uuid_generate_v4(), NULL, 'user'),
    (uuid_generate_v4(), NULL, 'moderator'),
    (uuid_generate_v4(), NULL, 'developer');

COMMIT;

-- Down migration
-- BEGIN;
-- DROP SCHEMA public CASCADE;
-- CREATE SCHEMA public;
-- COMMIT;
