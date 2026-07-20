-- =============================================
-- AIONEX Master Database Schema
-- This file combines all schema files in order
-- =============================================

-- Enable extensions
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";
CREATE EXTENSION IF NOT EXISTS "pgcrypto";

-- Import all schema files in order
\i users.sql
\i roles.sql
\i permissions.sql
\i ai.sql
\i notifications.sql
\i audit.sql

-- =============================================
-- Additional Indexes (Cross-table)
-- =============================================

-- Composite indexes for common queries
CREATE INDEX IF NOT EXISTS idx_users_status_deleted ON users(status, deleted_at);
CREATE INDEX IF NOT EXISTS idx_user_roles_user_role ON user_roles(user_id, role);
CREATE INDEX IF NOT EXISTS idx_predictions_model_status ON predictions(model_id, status);

-- Full text search index on users
CREATE INDEX IF NOT EXISTS idx_users_search ON users USING GIN (
    to_tsvector('english', coalesce(first_name, '') || ' ' || coalesce(last_name, '') || ' ' || coalesce(email, ''))
);

-- =============================================
-- Comments for documentation
-- =============================================

COMMENT ON TABLE users IS 'User accounts and authentication';
COMMENT ON TABLE user_roles IS 'User role assignments';
COMMENT ON TABLE roles IS 'Role definitions and permissions';
COMMENT ON TABLE permissions IS 'System permissions';
COMMENT ON TABLE ai_models IS 'AI model registry';
COMMENT ON TABLE predictions IS 'AI prediction results';
COMMENT ON TABLE notifications IS 'User notifications';
COMMENT ON TABLE audit_logs IS 'System audit trail';
