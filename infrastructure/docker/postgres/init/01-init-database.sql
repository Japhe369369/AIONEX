-- =============================================
-- AIONEX Database Initialization Script
-- =============================================

-- Create extensions
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";
CREATE EXTENSION IF NOT EXISTS "pgcrypto";
CREATE EXTENSION IF NOT EXISTS "citext";
CREATE EXTENSION IF NOT EXISTS "hstore";
CREATE EXTENSION IF NOT EXISTS "ltree";

-- Create schemas
CREATE SCHEMA IF NOT EXISTS aionex;
CREATE SCHEMA IF NOT EXISTS audit;

-- Set default schema
SET search_path TO aionex, public, audit;

-- Create core tables
CREATE TABLE IF NOT EXISTS aionex.users (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    email CITEXT UNIQUE NOT NULL,
    username VARCHAR(50) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    full_name VARCHAR(100),
    role VARCHAR(20) DEFAULT 'user',
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE
);

-- Create audit log table
CREATE TABLE IF NOT EXISTS audit.logs (
    id BIGSERIAL PRIMARY KEY,
    user_id UUID REFERENCES aionex.users(id) ON DELETE SET NULL,
    action VARCHAR(50) NOT NULL,
    resource_type VARCHAR(50),
    resource_id VARCHAR(100),
    changes JSONB,
    ip_address INET,
    user_agent TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Create files table (for MinIO tracking)
CREATE TABLE IF NOT EXISTS aionex.files (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID REFERENCES aionex.users(id) ON DELETE SET NULL,
    bucket_name VARCHAR(50) NOT NULL,
    object_name VARCHAR(255) NOT NULL,
    file_name VARCHAR(255) NOT NULL,
    file_size BIGINT,
    mime_type VARCHAR(100),
    checksum VARCHAR(64),
    metadata JSONB DEFAULT '{}',
    is_public BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    expires_at TIMESTAMP WITH TIME ZONE
);

-- Create indexes
CREATE INDEX IF NOT EXISTS idx_users_email ON aionex.users(email);
CREATE INDEX IF NOT EXISTS idx_users_username ON aionex.users(username);
CREATE INDEX IF NOT EXISTS idx_users_created_at ON aionex.users(created_at);
CREATE INDEX IF NOT EXISTS idx_audit_logs_user_id ON audit.logs(user_id);
CREATE INDEX IF NOT EXISTS idx_audit_logs_created_at ON audit.logs(created_at);
CREATE INDEX IF NOT EXISTS idx_audit_logs_action ON audit.logs(action);
CREATE INDEX IF NOT EXISTS idx_files_user_id ON aionex.files(user_id);
CREATE INDEX IF NOT EXISTS idx_files_bucket ON aionex.files(bucket_name);
CREATE INDEX IF NOT EXISTS idx_files_created_at ON aionex.files(created_at);

-- Create update timestamp function
CREATE OR REPLACE FUNCTION update_updated_at()
RETURNS TRIGGER AS '
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
' LANGUAGE plpgsql;

-- Create trigger for users table
CREATE TRIGGER trg_update_users_updated_at
    BEFORE UPDATE ON aionex.users
    FOR EACH ROW
    EXECUTE FUNCTION update_updated_at();

-- Insert default admin user (password: admin123)
INSERT INTO aionex.users (email, username, password_hash, full_name, role)
VALUES (
    'admin@aionex.com',
    'admin',
    crypt('admin123', gen_salt('bf')),
    'System Administrator',
    'admin'
) ON CONFLICT (email) DO NOTHING;

-- Grant privileges
GRANT USAGE ON SCHEMA aionex TO postgres;
GRANT USAGE ON SCHEMA audit TO postgres;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA aionex TO postgres;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA audit TO postgres;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA aionex TO postgres;

-- Output success message
DO '
BEGIN
    RAISE NOTICE ''AIONEX database initialized successfully!'';
END;
';
