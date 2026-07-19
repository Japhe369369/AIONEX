# UI Components Package

Shared UI components for all AIONEX applications.

## Purpose

This package provides reusable UI components that work across:
- Mobile (Flutter/React Native)
- Desktop (React/Electron)
- Web (React/TypeScript)

## Components

### Layout
- Container
- Grid
- Stack
- Flex

### Navigation
- Navbar
- Sidebar
- Tabs
- Breadcrumbs

### Forms
- Input
- Select
- Checkbox
- Radio
- Switch
- Textarea
- Form validation

### Feedback
- Alert
- Toast
- Modal
- Spinner
- Skeleton

### Data Display
- Table
- Card
- Badge
- Avatar
- Tooltip

### Buttons
- Button
- IconButton
- ButtonGroup

## Installation

### Web/Desktop
\\\ash
npm install @aionex/ui
\\\

### Mobile
\\\ash
flutter pub add aionex_ui
\\\

## Usage

### React/TypeScript
\\\	sx
import { Button, Card, Input } from '@aionex/ui';

function App() {
  return (
    <Card>
      <Input placeholder="Enter text" />
      <Button variant="primary">Submit</Button>
    </Card>
  );
}
\\\

### Flutter
\\\dart
import 'package:aionex_ui/aionex_ui.dart';

class MyWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return AionexCard(
      child: Column(
        children: [
          AionexInput(hint: 'Enter text'),
          AionexButton(
            text: 'Submit',
            variant: ButtonVariant.primary,
          ),
        ],
      ),
    );
  }
}
\\\

## Design System

- **Colors**: Primary, Secondary, Success, Warning, Error
- **Typography**: Font families, sizes, weights
- **Spacing**: Margin, padding utilities
- **Breakpoints**: Mobile, Tablet, Desktop

## Theme Support

Supports light and dark themes with easy customization.

## Accessibility

All components are WCAG 2.1 AA compliant:
- Keyboard navigation
- Screen reader support
- Proper ARIA attributes
- Focus management
- Color contrast compliance

## Development

\\\ash
cd packages/ui
npm install
npm run build
npm test
\\\

## Contributing

1. Create a component in \src/\
2. Write tests in \	ests/\
3. Document the component
4. Submit a PR
