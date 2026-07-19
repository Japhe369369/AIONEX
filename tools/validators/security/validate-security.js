#!/usr/bin/env node

/**
 * AIONEX Security Validator
 * Validates security configurations
 */

const fs = require('fs');
const path = require('path');

// Security rules
const securityRules = {
    'JWT_SECRET': {
        required: true,
        pattern: /^.{32,}$/,
        message: 'JWT secret must be at least 32 characters',
    },
    'DB_PASSWORD': {
        required: true,
        pattern: /^(?=.*[a-z])(?=.*[A-Z])(?=.*\d).{8,}$/,
        message: 'Database password must contain uppercase, lowercase, and numbers',
    },
    'API_KEY': {
        required: true,
        pattern: /^[a-zA-Z0-9]{32,}$/,
        message: 'API key must be at least 32 alphanumeric characters',
    },
    'ENCRYPTION_KEY': {
        required: false,
        pattern: /^.{32,}$/,
        message: 'Encryption key should be at least 32 characters',
    },
};

function validateEnvironment() {
    const envFile = path.join(process.cwd(), '.env');
    if (!fs.existsSync(envFile)) {
        console.warn('⚠️  .env file not found');
        return;
    }

    const envContent = fs.readFileSync(envFile, 'utf8');
    const envVars = envContent.split('\n').reduce((acc, line) => {
        const [key, value] = line.split('=');
        if (key && value) {
            acc[key.trim()] = value.trim();
        }
        return acc;
    }, {});

    let hasErrors = false;

    for (const [key, rule] of Object.entries(securityRules)) {
        const value = envVars[key];
        
        if (rule.required && !value) {
            console.error(❌ Missing required environment variable: );
            hasErrors = true;
            continue;
        }

        if (value && rule.pattern && !rule.pattern.test(value)) {
            console.error(❌ Invalid : );
            hasErrors = true;
        }
    }

    if (!hasErrors) {
        console.log('✅ Security validation passed!');
    } else {
        process.exit(1);
    }
}

// Command line interface
if (require.main === module) {
    validateEnvironment();
}

module.exports = { validateEnvironment };
