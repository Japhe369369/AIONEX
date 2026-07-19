# AIONEX Automation Scripts

Collection of automation scripts for the AIONEX ecosystem.

## Script Structure

\\\
scripts/
├── build/          # Build scripts
│   ├── build-backend.sh
│   ├── build-web.sh
│   └── build-mobile.sh
├── deploy/         # Deployment scripts
│   ├── deploy-dev.sh
│   └── deploy-prod.sh
├── backup/         # Backup scripts
│   ├── backup.sh
│   └── restore.sh
├── database/       # Database scripts
│   └── manage-db.sh
└── utilities/      # Utility scripts
    └── utils.sh
\\\

## Usage

### Build Scripts

\\\ash
# Build backend
./scripts/build/build-backend.sh

# Build web
./scripts/build/build-web.sh

# Build mobile
./scripts/build/build-mobile.sh
\\\

### Deployment Scripts

\\\ash
# Deploy to development
./scripts/deploy/deploy-dev.sh

# Deploy to production
./scripts/deploy/deploy-prod.sh
\\\

### Backup Scripts

\\\ash
# Backup database and files
./scripts/backup/backup.sh

# Restore from backup
./scripts/backup/restore.sh
\\\

### Database Scripts

\\\ash
# Manage database (migrations, seed, reset)
./scripts/database/manage-db.sh
\\\

### Utility Scripts

\\\ash
# Various utilities (clean, check, format)
./scripts/utilities/utils.sh
\\\

## Automation

### CI/CD Integration

These scripts can be integrated with GitHub Actions:

\\\yaml
- name: Build Backend
  run: ./scripts/build/build-backend.sh

- name: Deploy to Development
  run: ./scripts/deploy/deploy-dev.sh
\\\

### Cron Jobs

Schedule backups:

\\\cron
# Daily backup at 2 AM
0 2 * * * /path/to/aionex/scripts/backup/backup.sh
\\\

## Environment Variables

Most scripts require these environment variables:

\\\nv
DB_HOST=localhost
DB_PORT=5432
DB_NAME=aionex
DB_USER=postgres
DB_PASSWORD=your-password
\\\

## Security

- All scripts are executable: \chmod +x scripts/**/*.sh\
- Sensitive data should be in \.env\ files
- Never commit secrets to version control

## Contributing

1. Add your script
2. Make it executable
3. Document it here
4. Submit PR

## License

MIT - See LICENSE file for details
