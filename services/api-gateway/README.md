# API Gateway Service

The API Gateway serves as the entry point for all client requests, handling routing, authentication, rate limiting, and request aggregation.

## Responsibilities

- Route requests to appropriate microservices
- Authentication and authorization
- Rate limiting and throttling
- Request/response transformation
- Load balancing
- Circuit breaking
- Request logging and monitoring

## Technologies

- Node.js / Express
- http-proxy-middleware
- express-rate-limit
- JWT validation
- Helmet for security

## Endpoints

- /api/v1/* - Main API routes
- /auth/* - Authentication routes
- /ai/* - AI service routes
- /health - Health check endpoint

## Setup

\\\ash
cd services/api-gateway
npm install
npm run dev
\\\

## Environment Variables

- PORT=3000
- JWT_SECRET=your-secret
- AUTH_SERVICE_URL=http://auth-service:3001
- AI_SERVICE_URL=http://ai-service:5000
- USER_SERVICE_URL=http://users-service:3002
- RATE_LIMIT_WINDOW_MS=900000
- RATE_LIMIT_MAX_REQUESTS=100

## Configuration

See config/default.yaml for service configuration.
