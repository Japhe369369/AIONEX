# Networking Package

Shared networking utilities for all AIONEX applications.

## Purpose

This package provides networking-related functions used across:
- Frontend applications
- Backend services
- Mobile applications

## Features

### HTTP Client
- Request/response interceptors
- Error handling
- Retry logic
- Timeout management
- Caching

### WebSocket
- Connection management
- Reconnection logic
- Message handling
- Heartbeat monitoring

### API Client
- REST API client
- GraphQL client
- File upload/download
- Streaming support

### Utilities
- URL builder
- Query string parser
- Response transformer
- Status code helpers

## Installation

\\\ash
npm install @aionex/networking
\\\

## Usage

### HTTP Client
\\\	ypescript
import { HttpClient, createClient } from '@aionex/networking';

const client = createClient({
  baseURL: 'https://api.aionex.com',
  timeout: 30000,
  headers: {
    'Content-Type': 'application/json',
  },
});

// GET request
const users = await client.get('/users');

// POST request
const user = await client.post('/users', { name: 'John' });

// With authentication
const authClient = createClient({
  baseURL: 'https://api.aionex.com',
  token: 'your-jwt-token',
});
\\\

### WebSocket
\\\	ypescript
import { WebSocketClient } from '@aionex/networking';

const ws = new WebSocketClient('wss://ws.aionex.com');

ws.connect();

ws.on('message', (data) => {
  console.log('Received:', data);
});

ws.send({ type: 'ping' });
\\\

### API Client
\\\	ypescript
import { ApiClient } from '@aionex/networking';

const api = new ApiClient({
  baseURL: 'https://api.aionex.com',
  endpoints: {
    users: '/users',
    posts: '/posts',
  },
});

const users = await api.users.list();
const user = await api.users.get('123');
\\\

## Development

\\\ash
cd packages/networking
npm install
npm run build
npm test
\\\

## Contributing

1. Add networking utility
2. Write tests
3. Document the utility
4. Submit PR
