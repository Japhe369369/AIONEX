-- =============================================
-- AIONEX Audit Schema
-- =============================================

-- Audit logs table
CREATE TABLE IF NOT EXISTS audit_logs (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID REFERENCES users(id) ON DELETE SET NULL,
    action VARCHAR(100) NOT NULL,
    resource_type VARCHAR(50),
    resource_id UUID,
    changes JSONB,
    ip_address INET,
    user_agent TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Login attempts table
CREATE TABLE IF NOT EXISTS login_attempts (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID REFERENCES users(id) ON DELETE CASCADE,
    email VARCHAR(255),
    ip_address INET,
    user_agent TEXT,
    success BOOLEAN DEFAULT FALSE,
    attempted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- System events table
CREATE TABLE IF NOT EXISTS system_events (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    event_type VARCHAR(100) NOT NULL,
    event_data JSONB,
    source VARCHAR(100),
    severity VARCHAR(50) DEFAULT 'info',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX IF NOT EXISTS idx_audit_logs_user_id ON audit_logs(user_id);
CREATE INDEX IF NOT EXISTS idx_audit_logs_created_at ON audit_logs(created_at);
CREATE INDEX IF NOT EXISTS idx_login_attempts_user_id ON login_attempts(user_id);
CREATE INDEX IF NOT EXISTS idx_login_attempts_attempted_at ON login_attempts(attempted_at);
CREATE INDEX IF NOT EXISTS idx_system_events_event_type ON system_events(event_type);
CREATE INDEX IF NOT EXISTS idx_system_events_created_at ON system_events(created_at);

-- View for recent activity
CREATE OR REPLACE VIEW recent_activity AS
SELECT 
    a.id,
    a.action,
    a.resource_type,
    a.resource_id,
    a.created_at,
    u.email AS user_email,
    u.first_name,
    u.last_name,
    a.ip_address
FROM audit_logs a
LEFT JOIN users u ON a.user_id = u.id
WHERE a.created_at > NOW() - INTERVAL '7 days'
ORDER BY a.created_at DESC;

-- View for failed logins
CREATE OR REPLACE VIEW failed_logins AS
SELECT 
    l.id,
    l.email,
    l.ip_address,
    l.attempted_at,
    u.email AS user_email
FROM login_attempts l
LEFT JOIN users u ON l.user_id = u.id
WHERE l.success = FALSE
ORDER BY l.attempted_at DESC;

-- Function to log audit events
CREATE OR REPLACE FUNCTION log_audit_event(
    p_user_id UUID,
    p_action VARCHAR(100),
    p_resource_type VARCHAR(50),
    p_resource_id UUID,
    p_changes JSONB,
    p_ip_address INET,
    p_user_agent TEXT
) RETURNS UUID AS Yellow
DECLARE
    v_audit_id UUID;
BEGIN
    INSERT INTO audit_logs (
        id, user_id, action, resource_type, resource_id,
        changes, ip_address, user_agent, created_at
    ) VALUES (
        uuid_generate_v4(),
        p_user_id,
        p_action,
        p_resource_type,
        p_resource_id,
        p_changes,
        p_ip_address,
        p_user_agent,
        CURRENT_TIMESTAMP
    ) RETURNING id INTO v_audit_id;
    
    RETURN v_audit_id;
END;
Yellow LANGUAGE plpgsql SECURITY DEFINER;
