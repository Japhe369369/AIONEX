# AIONEX Shared Packages

Monorepo packages shared across all AIONEX applications.

## Package Structure

\\\
packages/
├── ui/           # Shared UI components
├── models/       # Data models and types
├── utilities/    # Utility functions
├── constants/    # Constants and enums
├── security/     # Security utilities
└── networking/   # Networking utilities
\\\

## Package Summary

| Package | Description | Technologies |
|---------|-------------|--------------|
| **ui** | UI components | React, TypeScript, CSS |
| **models** | Data models | TypeScript, Python, Dart |
| **utilities** | Utilities | TypeScript, JavaScript |
| **constants** | Constants | TypeScript, JSON |
| **security** | Security utils | TypeScript, JWT, Crypto |
| **networking** | HTTP/WS client | Axios, WebSocket |

## Development

### Build All Packages
\\\ash
npm run build:all
\\\

### Test All Packages
\\\ash
npm run test:all
\\\

### Lint All Packages
\\\ash
npm run lint:all
\\\

## Usage in Applications

### Web Application
\\\json
{
  "dependencies": {
    "@aionex/ui": "^1.0.0",
    "@aionex/models": "^1.0.0",
    "@aionex/utilities": "^1.0.0"
  }
}
\\\

### Mobile Application (Flutter)
\\\yaml
dependencies:
  aionex_ui: ^1.0.0
  aionex_models: ^1.0.0
  aionex_utilities: ^1.0.0
\\\

## Publishing

Packages are published to npm registry:

\\\ash
cd packages/[package-name]
npm publish
\\\

## Versioning

All packages follow semantic versioning (MAJOR.MINOR.PATCH).

## Contributing

1. Create a branch from \develop\
2. Make your changes
3. Write tests
4. Update documentation
5. Submit PR

## License

MIT - See LICENSE file for details
