# Security Package

Shared security utilities for all AIONEX applications.

## Purpose

This package provides security-related functions used across:
- Frontend applications
- Backend services
- Mobile applications

## Features

### Authentication
- JWT token generation and validation
- Password hashing and verification
- Session management
- OAuth2 helpers

### Authorization
- Role-based access control (RBAC)
- Permission checking
- Policy enforcement

### Encryption
- AES encryption/decryption
- RSA key management
- Hash functions

### Security Utilities
- Input sanitization
- XSS prevention
- CSRF protection
- SQL injection prevention
- Rate limiting helpers

## Installation

\\\ash
npm install @aionex/security
\\\

## Usage

### JWT
\\\	ypescript
import { JWT, Password, Encryption } from '@aionex/security';

// Generate JWT
const token = JWT.generate({ userId: '123' }, 'secret', { expiresIn: '7d' });

// Verify JWT
const decoded = JWT.verify(token, 'secret');

// Hash password
const hash = await Password.hash('myPassword');

// Verify password
const isValid = await Password.verify('myPassword', hash);

// Encrypt data
const encrypted = Encryption.encrypt('sensitive data', 'key');

// Decrypt data
const decrypted = Encryption.decrypt(encrypted, 'key');
\\\

### RBAC
\\\	ypescript
import { RBAC, PERMISSIONS } from '@aionex/security';

const userRole = 'admin';
const hasPermission = RBAC.hasPermission(userRole, PERMISSIONS.DELETE_USER);
\\\

## Development

\\\ash
cd packages/security
npm install
npm run build
npm test
\\\

## Contributing

1. Add security utility
2. Write tests
3. Document the utility
4. Submit PR
