-- =============================================
-- AIONEX Permissions Schema
-- =============================================

-- Permissions table
CREATE TABLE IF NOT EXISTS permissions (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    resource VARCHAR(100) NOT NULL,
    action VARCHAR(50) NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(resource, action)
);

-- User permissions table
CREATE TABLE IF NOT EXISTS user_permissions (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID REFERENCES users(id) ON DELETE CASCADE,
    permission_id UUID REFERENCES permissions(id) ON DELETE CASCADE,
    granted_by UUID REFERENCES users(id),
    granted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    expires_at TIMESTAMP,
    UNIQUE(user_id, permission_id)
);

-- Role permissions table
CREATE TABLE IF NOT EXISTS role_permissions (
    role_id UUID REFERENCES roles(id) ON DELETE CASCADE,
    permission_id UUID REFERENCES permissions(id) ON DELETE CASCADE,
    granted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (role_id, permission_id)
);

-- Indexes
CREATE INDEX IF NOT EXISTS idx_permissions_resource ON permissions(resource);
CREATE INDEX IF NOT EXISTS idx_user_permissions_user_id ON user_permissions(user_id);
CREATE INDEX IF NOT EXISTS idx_role_permissions_role_id ON role_permissions(role_id);

-- Default permissions
INSERT INTO permissions (id, resource, action, description) VALUES
    (uuid_generate_v4(), 'users', 'create', 'Create new users'),
    (uuid_generate_v4(), 'users', 'read', 'Read user data'),
    (uuid_generate_v4(), 'users', 'update', 'Update user data'),
    (uuid_generate_v4(), 'users', 'delete', 'Delete users'),
    (uuid_generate_v4(), 'ai_models', 'create', 'Create AI models'),
    (uuid_generate_v4(), 'ai_models', 'read', 'Read AI models'),
    (uuid_generate_v4(), 'ai_models', 'update', 'Update AI models'),
    (uuid_generate_v4(), 'ai_models', 'delete', 'Delete AI models'),
    (uuid_generate_v4(), 'documents', 'create', 'Create documents'),
    (uuid_generate_v4(), 'documents', 'read', 'Read documents'),
    (uuid_generate_v4(), 'documents', 'update', 'Update documents'),
    (uuid_generate_v4(), 'documents', 'delete', 'Delete documents'),
    (uuid_generate_v4(), 'settings', 'read', 'Read system settings'),
    (uuid_generate_v4(), 'settings', 'update', 'Update system settings')
ON CONFLICT (resource, action) DO NOTHING;
