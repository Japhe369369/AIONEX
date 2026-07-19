# AIONEX Web Application

Modern web application for the AIONEX ecosystem.

## Tech Stack

- **Framework**: React 18 with TypeScript
- **Build Tool**: Vite
- **Styling**: Tailwind CSS
- **State Management**: Redux Toolkit
- **Data Fetching**: TanStack Query
- **Routing**: React Router v6
- **Forms**: React Hook Form + Zod
- **Testing**: Vitest + Playwright
- **HTTP Client**: Axios

## Prerequisites

- Node.js 18+
- npm or yarn

## Getting Started

### Installation

\\\ash
cd apps/web
npm install
\\\

### Development

\\\ash
npm run dev
# Open http://localhost:3000
\\\

### Build

\\\ash
npm run build
\\\

### Preview Production Build

\\\ash
npm run preview
\\\

### Testing

\\\ash
npm test          # Unit tests
npm run test:ui   # Vitest UI
npm run test:e2e  # E2E tests
\\\

### Linting & Formatting

\\\ash
npm run lint
npm run format
\\\

## Project Structure

\\\
apps/web/
├── public/          # Static assets
├── src/
│   ├── components/  # Reusable components
│   ├── pages/       # Page components
│   ├── services/    # API services
│   ├── hooks/       # Custom React hooks
│   ├── context/     # React context
│   ├── styles/      # Global styles
│   ├── types/       # TypeScript types
│   └── utils/       # Utility functions
├── assets/          # Images, fonts, icons
├── tests/
│   ├── unit/        # Unit tests
│   ├── integration/ # Integration tests
│   └── e2e/         # End-to-end tests
├── .env.example     # Environment variables template
├── index.html       # HTML entry point
├── package.json     # Dependencies
├── vite.config.ts   # Vite configuration
├── tsconfig.json    # TypeScript configuration
├── tailwind.config.js # Tailwind configuration
└── postcss.config.js # PostCSS configuration
\\\

## Environment Variables

Create a \.env\ file with:

\\\nv
VITE_API_URL=http://localhost:5000/api
VITE_AI_SERVICE_URL=http://localhost:5001/ai
VITE_APP_ENV=development
\\\

## Deployment

### Docker

\\\ash
docker build -t aionex-web .
docker run -p 80:80 aionex-web
\\\

### Static Hosting

Build and deploy the \dist\ folder to any static hosting service.

## Contributing

1. Create a feature branch from \develop\
2. Make your changes
3. Write tests
4. Submit a pull request
