#!/usr/bin/env node

/**
 * AIONEX Service Generator
 * Generates backend services with Express
 */

const fs = require('fs');
const path = require('path');

// Get service name from command line
const serviceName = process.argv[2];
if (!serviceName) {
    console.error('Please provide a service name');
    console.log('Usage: npm run generate:service ServiceName');
    process.exit(1);
}

const serviceDir = path.join(process.cwd(), 'services', serviceName);

// Create service directory
if (!fs.existsSync(serviceDir)) {
    fs.mkdirSync(serviceDir, { recursive: true });
    fs.mkdirSync(path.join(serviceDir, 'src'), { recursive: true });
    fs.mkdirSync(path.join(serviceDir, 'tests'), { recursive: true });
}

// Service template
const serviceTemplate = 
import express from 'express';
import cors from 'cors';
import helmet from 'helmet';
import dotenv from 'dotenv';

dotenv.config();

const app = express();
const PORT = process.env.PORT || 3000;

// Middleware
app.use(helmet());
app.use(cors());
app.use(express.json());
app.use(express.urlencoded({ extended: true }));

// Health check
app.get('/health', (req, res) => {
    res.json({
        status: 'OK',
        service: '',
        timestamp: new Date().toISOString(),
    });
});

// Routes
app.get('/', (req, res) => {
    res.json({
        message: ' service is running',
        version: '1.0.0',
    });
});

// Start server
app.listen(PORT, () => {
    console.log(\${serviceName} service running on port \\);
});

export default app;
;

// Package.json template
const packageTemplate = 
{
    "name": "aionex-",
    "version": "1.0.0",
    "description": " service for AIONEX",
    "main": "src/index.js",
    "scripts": {
        "start": "node src/index.js",
        "dev": "nodemon src/index.js",
        "test": "jest",
        "lint": "eslint src/**/*.js"
    },
    "dependencies": {
        "express": "^4.18.2",
        "cors": "^2.8.5",
        "helmet": "^7.0.0",
        "dotenv": "^16.3.1"
    },
    "devDependencies": {
        "nodemon": "^3.0.1",
        "jest": "^29.7.0",
        "eslint": "^8.54.0"
    }
}
;

// Test template
const testTemplate = 
import request from 'supertest';
import app from '../src/index';

describe(' Service', () => {
    test('GET /health returns status OK', async () => {
        const response = await request(app)
            .get('/health')
            .expect(200);
        expect(response.body.status).toBe('OK');
        expect(response.body.service).toBe('');
    });

    test('GET / returns service info', async () => {
        const response = await request(app)
            .get('/')
            .expect(200);
        expect(response.body.message).toContain('');
    });
});
;

// Write files
fs.writeFileSync(path.join(serviceDir, 'src', 'index.js'), serviceTemplate);
fs.writeFileSync(path.join(serviceDir, 'package.json'), packageTemplate);
fs.writeFileSync(path.join(serviceDir, 'tests', 'service.test.js'), testTemplate);

console.log(✅ Service  created successfully!);
console.log(📁 Location: );
