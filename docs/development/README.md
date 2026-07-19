# AIONEX Development Guide

## Overview

This guide provides everything you need to know to start developing with the AIONEX ecosystem.

## Prerequisites

### Required Software
- **Git**: 2.30+
- **Node.js**: 18+
- **npm**: 9+ or yarn: 1.22+
- **Docker**: 20.10+
- **Docker Compose**: 2.0+
- **PostgreSQL**: 15
- **Python**: 3.11+ (for AI services)
- **Flutter**: 3.0+ (for mobile)

### Optional
- **Kubernetes**: 1.24+
- **Terraform**: 1.5+
- **Visual Studio Code**: Latest
- **Postman**: Latest

## Development Environment

### Clone Repository
\\\ash
git clone https://github.com/aionex/aionex.git
cd aionex
\\\

### Install Dependencies

#### Root
\\\ash
npm install
\\\

#### Backend
\\\ash
cd services/backend
npm install
\\\

#### Web
\\\ash
cd apps/web
npm install
\\\

#### AI Services
\\\ash
cd services/ai
python -m venv venv
source venv/bin/activate  # Windows: venv\Scripts\activate
pip install -r requirements.txt
\\\

### Environment Variables

Create \.env\ files:

#### Backend
\\\nv
PORT=3000
DB_HOST=localhost
DB_PORT=5432
DB_NAME=aionex
DB_USER=postgres
DB_PASSWORD=postgres
JWT_SECRET=your-secret
\\\

#### Web
\\\nv
VITE_API_URL=http://localhost:3000/api
VITE_AI_URL=http://localhost:5000
\\\

## Database Setup

### Start Database
\\\ash
docker run -d \\
  --name aionex-db \\
  -e POSTGRES_DB=aionex \\
  -e POSTGRES_USER=postgres \\
  -e POSTGRES_PASSWORD=postgres \\
  -p 5432:5432 \\
  postgres:15-alpine
\\\

### Run Migrations
\\\ash
./database/scripts/migrate.sh
\\\

### Seed Data
\\\ash
psql -U postgres -d aionex -f database/seed/seed.sql
\\\

## Development Workflow

### Branching Strategy
\\\
main              # Production
develop           # Development
feature/*         # New features
bugfix/*          # Bug fixes
hotfix/*          # Emergency fixes
release/*         # Release preparation
\\\

### Workflow Steps

1. Create feature branch
\\\ash
git checkout develop
git pull
git checkout -b feature/your-feature
\\\

2. Make changes and commit
\\\ash
git add .
git commit -m "feat: description"
\\\

3. Push and create PR
\\\ash
git push origin feature/your-feature
# Create PR on GitHub
\\\

### Commit Convention

\\\
feat: New feature
fix: Bug fix
docs: Documentation
style: Code style
refactor: Refactoring
perf: Performance
test: Testing
chore: Chores
\\\

## Testing

### Run Tests

#### Backend
\\\ash
cd services/backend
npm test
\\\

#### Web
\\\ash
cd apps/web
npm test
\\\

#### AI
\\\ash
cd services/ai
pytest
\\\

### Test Coverage
\\\ash
npm run test:coverage
\\\

## Docker Development

### Build Images
\\\ash
docker-compose build
\\\

### Start Services
\\\ash
docker-compose up -d
\\\

### View Logs
\\\ash
docker-compose logs -f
\\\

### Stop Services
\\\ash
docker-compose down
\\\

## Code Quality

### Linting
\\\ash
npm run lint
\\\

### Formatting
\\\ash
npm run format
\\\

### Type Checking
\\\ash
npm run type-check
\\\

## CI/CD

### GitHub Actions
The CI/CD pipeline runs on every push and PR:

1. **Lint**: Code quality check
2. **Test**: Unit and integration tests
3. **Build**: Build applications
4. **Deploy**: Deploy to environments

### Deployments

#### Development
Auto-deploy on push to develop

#### Staging
Auto-deploy on PR merge to develop

#### Production
Manual approval required

## Debugging

### Backend
\\\ash
cd services/backend
npm run dev  # With hot reload
\\\

### Web
\\\ash
cd apps/web
npm run dev  # With hot reload
\\\

### AI
\\\ash
cd services/ai
python -m debugpy --listen 5678 app.py
\\\

## API Testing

### Postman Collection
Import \docs/api/AIONEX.postman_collection.json\

### cURL Examples
\\\ash
curl -X POST http://localhost:3000/auth/login \\
  -H "Content-Type: application/json" \\
  -d '{"email":"user@example.com","password":"password"}'
\\\

## Performance

### Profiling
\\\ash
npm run profile
\\\

### Benchmarks
\\\ash
npm run benchmark
\\\

## Security

### Security Checks
\\\ash
npm audit
\\\

### Dependency Updates
\\\ash
npm update
\\\

## Contributing

### Guidelines
1. Follow code style
2. Write tests
3. Update documentation
4. Submit PR

### Code Review Checklist
- [ ] Code follows style guide
- [ ] Tests pass
- [ ] Documentation updated
- [ ] No security issues
- [ ] Performance optimized

## Resources

### Documentation
- Architecture: /docs/architecture
- API: /docs/api
- Database: /docs/database
- UI: /docs/ui

### Support
- Slack: #aionex-dev
- Email: dev@aionex.com
- GitHub Issues

### Learning
- Tutorials: https://learn.aionex.com
- Videos: https://youtube.com/aionex
- Blog: https://blog.aionex.com
