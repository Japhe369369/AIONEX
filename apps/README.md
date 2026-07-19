# Mobile Application

AIONEX mobile application for iOS and Android platforms.

## Technologies
- Flutter / Kotlin (Android)
- Flutter / Swift (iOS)
- Material Design / Cupertino
- REST API / GraphQL integration

## Supported Platforms
- Android 5.0+ (API 21+)
- iOS 12.0+

## Setup
1. Install Flutter SDK
2. Install Android Studio / Xcode
3. Run lutter pub get
4. Run lutter run

## Development
- Follow Flutter best practices
- Use shared packages
- Write unit and widget tests
- Test on both Android and iOS

## Build
- Debug: lutter run
- Release: lutter build apk or lutter build ios
"@ | Out-File -FilePath "apps/mobile/README.md" -Encoding UTF8 -Force

# Create README for desktop
@"
# Desktop Application

AIONEX desktop application for Windows, macOS, and Linux platforms.

## Technologies
- Electron / React (Cross-platform)
- .NET MAUI (Windows/macOS)
- Qt / C++ (Performance critical)

## Supported Platforms
- Windows 10/11
- macOS 11.0+
- Linux (Ubuntu 20.04+)

## Setup
1. Install Node.js 18+ / .NET 8 SDK
2. Install dependencies: 
pm install
3. Run development: 
pm run dev
4. Build: 
pm run build

## Development
- Follow platform-specific guidelines
- Use MVVM pattern
- Write unit tests
- Ensure cross-platform compatibility

## Build
- Windows: 
pm run build:win
- macOS: 
pm run build:mac
- Linux: 
pm run build:linux
"@ | Out-File -FilePath "apps/desktop/README.md" -Encoding UTF8 -Force

# Create README for web
@"
# Web Application

AIONEX web application for modern browsers.

## Technologies
- React 18 / TypeScript
- Tailwind CSS
- Redux Toolkit / Zustand
- Vite (Build tool)
- React Router v6

## Browsers Supported
- Chrome 90+
- Firefox 88+
- Edge 90+
- Safari 14+

## Setup
1. Install Node.js 18+
2. Run 
pm install
3. Run 
pm run dev
4. Open http://localhost:3000

## Development
- Follow React best practices
- Write unit and integration tests
- Use shared UI components
- Ensure responsive design

## Build
- Development: 
pm run dev
- Production: 
pm run build
- Preview: 
pm run preview
"@ | Out-File -FilePath "apps/web/README.md" -Encoding UTF8 -Force

# Update root apps README
@"
# Applications

Cross-platform applications for the AIONEX ecosystem.

## Structure

\\\
apps/
├── mobile/     # iOS and Android mobile applications
├── desktop/    # Windows, macOS, Linux desktop applications
└── web/        # Web application for modern browsers
\\\

## Technology Stack

| Platform | Technology | Framework |
|----------|-----------|-----------|
| Mobile | Flutter / Kotlin / Swift | Material Design |
| Desktop | Electron / React | .NET MAUI / Qt |
| Web | React / TypeScript | Tailwind CSS |

## Shared Components

- UI components from \packages/ui-components\
- API client from \packages/api-client\
- Type definitions from \packages/types\

## Development Workflow

1. Choose your platform folder
2. Follow platform-specific setup instructions
3. Use shared packages where possible
4. Write tests
5. Submit pull request to develop branch

## Building for Production

Each application has its own build process documented in its README.
