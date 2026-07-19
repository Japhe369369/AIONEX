# AIONEX Test Configuration

## Test Types

### Unit Tests
- **Location**: tests/unit/
- **Framework**: Jest
- **Coverage Goal**: 80%
- **Run**: \
pm run test:unit\

### Integration Tests
- **Location**: tests/integration/
- **Framework**: Jest + Supertest
- **Database**: Test database
- **Run**: \
pm run test:integration\

### E2E Tests
- **Location**: tests/e2e/
- **Framework**: Playwright
- **Browsers**: Chrome, Firefox, WebKit
- **Run**: \
pm run test:e2e\

### Performance Tests
- **Location**: tests/performance/
- **Framework**: k6
- **Types**: Load, Stress, Soak
- **Run**: \
pm run test:performance\

### Security Tests
- **Location**: tests/security/
- **Tools**: Snyk, npm audit
- **Types**: Vulnerability, Penetration, Compliance
- **Run**: \
pm run test:security\

## Test Environment

### Environment Variables
\\\nv
NODE_ENV=test
TEST_DB_HOST=localhost
TEST_DB_PORT=5432
TEST_DB_NAME=aionex_test
TEST_DB_USER=postgres
TEST_DB_PASSWORD=postgres
TEST_API_URL=http://localhost:3000
\\\

### Test Database
- Separate database for testing
- Auto-migrate on test start
- Cleanup after each test

### Test Data
- Fixtures in \	ests/fixtures/\
- Factories for test data generation
- Seed data for common scenarios

## Running Tests

### All Tests
\\\ash
npm test
\\\

### Specific Test Type
\\\ash
npm run test:unit
npm run test:integration
npm run test:e2e
npm run test:performance
npm run test:security
\\\

### Watch Mode
\\\ash
npm run test:watch
\\\

### Coverage
\\\ash
npm run test:coverage
\\\

## CI/CD Integration

### GitHub Actions
Tests run automatically on:
- Pull requests
- Pushes to main/develop
- Scheduled runs

### Test Reporting
- JUnit XML reports
- Coverage reports
- Performance benchmarks

## Best Practices

### Unit Tests
- Test one thing at a time
- Use meaningful test names
- Keep tests independent
- Mock external dependencies

### Integration Tests
- Test real API calls
- Use test database
- Clean up after tests
- Test error scenarios

### E2E Tests
- Test user flows
- Test across browsers
- Use Page Object Pattern
- Keep tests reliable

### Performance Tests
- Baseline performance
- Test under load
- Monitor system resources
- Set performance budgets

### Security Tests
- Test for OWASP Top 10
- Scan dependencies
- Test authentication
- Test authorization
