# Constants Package

Shared constants for all AIONEX applications.

## Purpose

This package provides common constants used across:
- Frontend applications
- Backend services
- Mobile applications

## Constants

### API Constants
- API endpoints
- HTTP status codes
- Error codes
- Response types

### App Constants
- App name
- Version
- Default settings
- Feature flags

### System Constants
- Timeouts
- Limits
- Rate limits
- Cache durations

### Business Constants
- User roles
- Permission levels
- Status codes
- Categories

## Installation

\\\ash
npm install @aionex/constants
\\\

## Usage

\\\	ypescript
import { 
  API_ENDPOINTS, 
  HTTP_STATUS, 
  USER_ROLES,
  APP_CONFIG 
} from '@aionex/constants';

const usersUrl = API_ENDPOINTS.USERS;
const status = HTTP_STATUS.OK;
const adminRole = USER_ROLES.ADMIN;
const appVersion = APP_CONFIG.VERSION;
\\\

## Development

\\\ash
cd packages/constants
npm install
npm run build
\\\

## Contributing

1. Add constants
2. Document them
3. Submit PR
