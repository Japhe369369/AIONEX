-- =============================================
-- AIONEX Seed Data
-- =============================================

-- Admin user (password: Admin123!)
INSERT INTO users (
    id, email, password_hash, first_name, last_name, email_verified, status
) VALUES (
    '11111111-1111-1111-1111-111111111111',
    'admin@aionex.com',
    '',
    'Admin',
    'User',
    TRUE,
    'active'
) ON CONFLICT (email) DO NOTHING;

-- Sample user
INSERT INTO users (
    id, email, password_hash, first_name, last_name, email_verified, status
) VALUES (
    '22222222-2222-2222-2222-222222222222',
    'user@aionex.com',
    '',
    'Sample',
    'User',
    TRUE,
    'active'
) ON CONFLICT (email) DO NOTHING;

-- Sample AI models
INSERT INTO ai_models (id, name, version, description, type, status) VALUES
    ('33333333-3333-3333-3333-333333333333', 'sentiment-analysis', '1.0.0', 'Sentiment analysis model', 'nlp', 'active'),
    ('44444444-4444-4444-4444-444444444444', 'text-classification', '1.0.0', 'Text classification model', 'nlp', 'active'),
    ('55555555-5555-5555-5555-555555555555', 'image-recognition', '1.0.0', 'Image recognition model', 'vision', 'inactive')
ON CONFLICT (name, version) DO NOTHING;
