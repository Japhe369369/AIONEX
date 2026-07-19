#!/usr/bin/env node

/**
 * AIONEX Component Generator
 * Generates React components with TypeScript
 */

const fs = require('fs');
const path = require('path');

// Get component name from command line
const componentName = process.argv[2];
if (!componentName) {
    console.error('Please provide a component name');
    console.log('Usage: npm run generate:component ComponentName');
    process.exit(1);
}

const componentDir = path.join(process.cwd(), 'src/components', componentName);

// Create component directory
if (!fs.existsSync(componentDir)) {
    fs.mkdirSync(componentDir, { recursive: true });
}

// Component template
const componentTemplate = 
import React from 'react';
import './.css';

interface Props {
    className?: string;
    children?: React.ReactNode;
}

export const : React.FC<Props> = ({
    className = '',
    children,
}) => {
    return (
        <div className={\${componentName.toLowerCase()} \\}>
            {children}
        </div>
    );
};

export default ;
;

// Style template
const styleTemplate = 
. {
    /* Add your styles here */
}
;

// Test template
const testTemplate = 
import React from 'react';
import { render, screen } from '@testing-library/react';
import {  } from './';

describe('', () => {
    test('renders correctly', () => {
        render(<>Test Content</>);
        expect(screen.getByText('Test Content')).toBeInTheDocument();
    });
});
;

// Write files
fs.writeFileSync(path.join(componentDir, ${componentName}.tsx), componentTemplate);
fs.writeFileSync(path.join(componentDir, ${componentName}.css), styleTemplate);
fs.writeFileSync(path.join(componentDir, ${componentName}.test.tsx), testTemplate);

console.log(✅ Component  created successfully!);
console.log(📁 Location: );
