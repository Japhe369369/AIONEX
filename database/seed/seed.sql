-- =============================================
-- Seed Data
-- =============================================

-- Create admin user (password: Admin123!)
INSERT INTO users (
    id,
    email,
    password_hash,
    first_name,
    last_name,
    email_verified,
    status,
    created_at
) VALUES (
    '11111111-1111-1111-1111-111111111111',
    'admin@aionex.com',
    '', -- Use bcrypt to generate
    'Admin',
    'User',
    TRUE,
    'active',
    CURRENT_TIMESTAMP
) ON CONFLICT (email) DO NOTHING;

-- Assign admin role
INSERT INTO user_roles (user_id, role)
SELECT id, 'admin'
FROM users
WHERE email = 'admin@aionex.com'
ON CONFLICT (user_id, role) DO NOTHING;

-- Create sample user
INSERT INTO users (
    id,
    email,
    password_hash,
    first_name,
    last_name,
    email_verified,
    status,
    created_at
) VALUES (
    '22222222-2222-2222-2222-222222222222',
    'user@aionex.com',
    '',
    'Sample',
    'User',
    TRUE,
    'active',
    CURRENT_TIMESTAMP
) ON CONFLICT (email) DO NOTHING;

-- Insert sample organizations
INSERT INTO organizations (id, name, slug, description) VALUES
    ('33333333-3333-3333-3333-333333333333', 'AIONEX Inc.', 'aionex', 'Parent organization for AIONEX');

-- Insert sample team
INSERT INTO teams (id, organization_id, name, description) VALUES
    ('44444444-4444-4444-4444-444444444444', '33333333-3333-3333-3333-333333333333', 'Engineering', 'Engineering team');

-- Add users to team
INSERT INTO team_members (team_id, user_id, role) VALUES
    ('44444444-4444-4444-4444-444444444444', '11111111-1111-1111-1111-111111111111', 'admin'),
    ('44444444-4444-4444-4444-444444444444', '22222222-2222-2222-2222-222222222222', 'member');
