-- =============================================
-- AIONEX Roles Schema
-- =============================================

-- User roles table
CREATE TABLE IF NOT EXISTS user_roles (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID REFERENCES users(id) ON DELETE CASCADE,
    role VARCHAR(50) NOT NULL,
    assigned_by UUID REFERENCES users(id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    expires_at TIMESTAMP,
    UNIQUE(user_id, role)
);

-- Roles definition table
CREATE TABLE IF NOT EXISTS roles (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    name VARCHAR(50) UNIQUE NOT NULL,
    description TEXT,
    permissions JSONB DEFAULT '[]',
    is_system BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Team roles table
CREATE TABLE IF NOT EXISTS team_roles (
    team_id UUID REFERENCES teams(id) ON DELETE CASCADE,
    user_id UUID REFERENCES users(id) ON DELETE CASCADE,
    role VARCHAR(50) DEFAULT 'member',
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (team_id, user_id)
);

-- Indexes
CREATE INDEX IF NOT EXISTS idx_user_roles_user_id ON user_roles(user_id);
CREATE INDEX IF NOT EXISTS idx_user_roles_role ON user_roles(role);
CREATE INDEX IF NOT EXISTS idx_roles_name ON roles(name);

-- Default roles
INSERT INTO roles (id, name, description, permissions, is_system) VALUES
    (uuid_generate_v4(), 'admin', 'Full system access', '["*"]', TRUE),
    (uuid_generate_v4(), 'user', 'Standard user access', '["read", "write"]', TRUE),
    (uuid_generate_v4(), 'moderator', 'Moderator access', '["read", "write", "moderate"]', TRUE),
    (uuid_generate_v4(), 'developer', 'Developer access', '["read", "write", "deploy"]', TRUE)
ON CONFLICT (name) DO NOTHING;

-- View for user roles
CREATE OR REPLACE VIEW user_roles_view AS
SELECT 
    u.id AS user_id,
    u.email,
    u.first_name,
    u.last_name,
    ARRAY_AGG(r.role) AS roles
FROM users u
LEFT JOIN user_roles r ON u.id = r.user_id
WHERE u.deleted_at IS NULL
GROUP BY u.id, u.email, u.first_name, u.last_name;
