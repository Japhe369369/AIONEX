-- =============================================
-- AIONEX Notifications Schema
-- =============================================

-- Notifications table
CREATE TABLE IF NOT EXISTS notifications (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID REFERENCES users(id) ON DELETE CASCADE,
    type VARCHAR(50) NOT NULL,
    title VARCHAR(255) NOT NULL,
    body TEXT NOT NULL,
    data JSONB,
    priority VARCHAR(50) DEFAULT 'normal',
    read_at TIMESTAMP,
    delivered_at TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Notification preferences table
CREATE TABLE IF NOT EXISTS notification_preferences (
    user_id UUID PRIMARY KEY REFERENCES users(id) ON DELETE CASCADE,
    email_enabled BOOLEAN DEFAULT TRUE,
    push_enabled BOOLEAN DEFAULT TRUE,
    in_app_enabled BOOLEAN DEFAULT TRUE,
    sms_enabled BOOLEAN DEFAULT FALSE,
    preferences JSONB DEFAULT '{}',
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Notification templates table
CREATE TABLE IF NOT EXISTS notification_templates (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    name VARCHAR(100) UNIQUE NOT NULL,
    type VARCHAR(50) NOT NULL,
    subject_template TEXT,
    body_template TEXT,
    data_schema JSONB,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX IF NOT EXISTS idx_notifications_user_id ON notifications(user_id);
CREATE INDEX IF NOT EXISTS idx_notifications_read_at ON notifications(read_at);
CREATE INDEX IF NOT EXISTS idx_notifications_created_at ON notifications(created_at);
CREATE INDEX IF NOT EXISTS idx_notification_templates_name ON notification_templates(name);

-- View for unread notifications
CREATE OR REPLACE VIEW unread_notifications AS
SELECT *
FROM notifications
WHERE read_at IS NULL
ORDER BY created_at DESC;

-- Default notification templates
INSERT INTO notification_templates (id, name, type, subject_template, body_template) VALUES
    (uuid_generate_v4(), 'welcome_email', 'email', 'Welcome to AIONEX!', 'Welcome {{user.first_name}}! Thank you for joining AIONEX.'),
    (uuid_generate_v4(), 'password_reset', 'email', 'Password Reset Request', 'Click the link to reset your password: {{reset_link}}'),
    (uuid_generate_v4(), 'ai_prediction_complete', 'push', 'AI Prediction Complete', 'Your AI prediction is ready!'),
    (uuid_generate_v4(), 'file_uploaded', 'email', 'File Uploaded Successfully', 'Your file {{file_name}} has been uploaded.')
ON CONFLICT (name) DO NOTHING;

-- Trigger for updated_at
CREATE TRIGGER update_notification_preferences_updated_at
    BEFORE UPDATE ON notification_preferences
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_notification_templates_updated_at
    BEFORE UPDATE ON notification_templates
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
