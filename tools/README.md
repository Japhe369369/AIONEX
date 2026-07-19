# AIONEX Development Tools

Collection of development tools for the AIONEX ecosystem.

## Tool Structure

\\\
tools/
├── generators/      # Code generators
│   ├── component/   # React component generator
│   ├── service/     # Backend service generator
│   └── model/       # Database model generator
├── linters/         # Code linters
│   ├── eslint/      # JavaScript/TypeScript linter
│   ├── stylelint/   # CSS/SCSS linter
│   └── pylint/      # Python linter
├── formatters/      # Code formatters
│   ├── prettier/    # JavaScript/TypeScript formatter
│   ├── black/       # Python formatter
│   └── flutter/     # Flutter/Dart formatter
└── validators/      # Validators
    ├── schema/      # JSON schema validator
    ├── security/    # Security validator
    └── performance/ # Performance validator
\\\

## Generators

### Component Generator
\\\ash
# Generate a React component
node tools/generators/component/generate-component.js Button
\\\

### Service Generator
\\\ash
# Generate a backend service
node tools/generators/service/generate-service.js auth
\\\

### Model Generator
\\\ash
# Generate a database model
node tools/generators/model/generate-model.js User
\\\

## Linters

### ESLint
\\\ash
# Run ESLint
npx eslint src/**/*.{js,jsx,ts,tsx}

# Fix auto-fixable issues
npx eslint src/**/*.{js,jsx,ts,tsx} --fix
\\\

### StyleLint
\\\ash
# Run StyleLint
npx stylelint src/**/*.css

# Fix auto-fixable issues
npx stylelint src/**/*.css --fix
\\\

### Pylint
\\\ash
# Run Pylint
pylint services/ai/**/*.py
\\\

## Formatters

### Prettier
\\\ash
# Format code
npx prettier --write .

# Check format
npx prettier --check .
\\\

### Black
\\\ash
# Format Python code
black services/ai/**/*.py
\\\

### Flutter/Dart
\\\ash
# Format Dart code
dart format apps/mobile/lib/
\\\

## Validators

### Schema Validator
\\\ash
# Validate JSON schema
node tools/validators/schema/validate-schema.js schema.json data.json
\\\

### Security Validator
\\\ash
# Validate security configuration
node tools/validators/security/validate-security.js
\\\

### Performance Validator
\\\ash
# Validate performance metrics
node tools/validators/performance/validate-performance.js
\\\

## Installation

### Global Installation
\\\ash
# Install tools globally
npm install -g typescript eslint prettier stylelint pylint
\\\

### Project Installation
\\\ash
# Install as dev dependencies
npm install --save-dev typescript eslint prettier stylelint @typescript-eslint/eslint-plugin
\\\

## Configuration

Each tool has its own configuration file:
- **ESLint**: \.eslintrc.json\
- **StyleLint**: \.stylelintrc.json\
- **Pylint**: \.pylintrc\
- **Prettier**: \.prettierrc.json\
- **Black**: \pyproject.toml\
- **Dart**: \.dartformat\

## Integration with IDE

### VS Code
Install recommended extensions:
- ESLint
- Prettier
- StyleLint
- Python (with pylint)
- Flutter/Dart

### Configuration
\\\json
{
  "editor.formatOnSave": true,
  "editor.codeActionsOnSave": {
    "source.fixAll.eslint": true,
    "source.fixAll.stylelint": true
  },
  "eslint.validate": [
    "javascript",
    "javascriptreact",
    "typescript",
    "typescriptreact"
  ],
  "prettier.requireConfig": true
}
\\\

## CI/CD Integration

### GitHub Actions
\\\yaml
- name: Lint
  run: |
    npx eslint .
    npx stylelint **/*.css
    pylint services/ai/**/*.py

- name: Format Check
  run: |
    npx prettier --check .
    black --check services/ai/**/*.py

- name: Validate
  run: |
    node tools/validators/schema/validate-schema.js
    node tools/validators/security/validate-security.js
\\\

## Customization

### Adding New Generators
1. Create a new directory in \	ools/generators/\
2. Add the generator script
3. Document it in this README

### Adding New Linters
1. Create a new directory in \	ools/linters/\
2. Add the linter configuration
3. Document it in this README

## Contributing

1. Add your tool
2. Document it here
3. Submit PR

## License

MIT - See LICENSE file for details
