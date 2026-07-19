# Models Package

Shared data models and types for all AIONEX applications.

## Purpose

This package provides type-safe data models that are shared across:
- Frontend applications (React, Flutter)
- Backend services (Node.js, Python)
- Mobile applications

## Models

### User Models
- User
- UserProfile
- UserPreferences
- UserRole
- UserSession

### AI Models
- AIModel
- TrainingJob
- Prediction
- Dataset
- ModelMetric

### Content Models
- Document
- File
- Message
- Notification
- Comment

### Business Models
- Organization
- Team
- Project
- Task
- Workflow

### System Models
- Config
- Setting
- AuditLog
- Metric
- HealthCheck

## Installation

\\\ash
npm install @aionex/models
\\\

## Usage

### TypeScript/JavaScript
\\\	ypescript
import { User, AIModel, Prediction } from '@aionex/models';

const user: User = {
  id: '123',
  email: 'user@example.com',
  firstName: 'John',
  lastName: 'Doe',
  createdAt: new Date(),
};

const prediction: Prediction = {
  id: 'pred-1',
  modelId: 'model-1',
  input: { text: 'Hello AI' },
  output: { result: 'World' },
  confidence: 0.95,
  timestamp: new Date(),
};
\\\

### Python
\\\python
from aionex_models import User, AIModel

user = User(
    id='123',
    email='user@example.com',
    first_name='John',
    last_name='Doe'
)
\\\

### Flutter/Dart
\\\dart
import 'package:aionex_models/aionex_models.dart';

final user = User(
  id: '123',
  email: 'user@example.com',
  firstName: 'John',
  lastName: 'Doe',
);
\\\

## Validation

Models include validation rules:
- Required fields
- Email format
- Password strength
- Date ranges
- Custom validators

## Serialization

Models support:
- JSON serialization/deserialization
- Database mapping
- API contract generation
- OpenAPI/Swagger generation

## Development

\\\ash
cd packages/models
npm install
npm run build
npm test
\\\

## Contributing

1. Add or update models in \src/\
2. Write tests
3. Update documentation
4. Submit PR
