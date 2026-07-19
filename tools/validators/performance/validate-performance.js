#!/usr/bin/env node

/**
 * AIONEX Performance Validator
 * Validates performance metrics and budgets
 */

const fs = require('fs');
const path = require('path');

// Performance budgets
const performanceBudgets = {
    'backend': {
        'api_latency_max': 200, // milliseconds
        'db_query_max': 100,    // milliseconds
        'memory_limit': 512,    // MB
        'cpu_limit': 80,        // percent
    },
    'web': {
        'first_contentful_paint': 1800, // milliseconds
        'largest_contentful_paint': 2500, // milliseconds
        'total_blocking_time': 300,      // milliseconds
        'cumulative_layout_shift': 0.1,  // score
    },
    'mobile': {
        'app_startup_time': 2000, // milliseconds
        'frame_rate': 60,         // FPS
        'memory_usage': 200,      // MB
    },
};

function validatePerformance() {
    const reportFile = path.join(process.cwd(), 'performance-report.json');
    
    if (!fs.existsSync(reportFile)) {
        console.warn('⚠️  Performance report not found');
        console.log('Generate report using: npm run performance:report');
        return;
    }

    const report = JSON.parse(fs.readFileSync(reportFile, 'utf8'));
    let hasErrors = false;

    // Validate backend metrics
    if (report.backend) {
        const budgets = performanceBudgets.backend;
        for (const [key, value] of Object.entries(budgets)) {
            if (report.backend[key] > value) {
                console.error(❌ : ms exceeds budget of ms);
                hasErrors = true;
            }
        }
    }

    // Validate web metrics
    if (report.web) {
        const budgets = performanceBudgets.web;
        for (const [key, value] of Object.entries(budgets)) {
            if (report.web[key] > value) {
                console.error(❌ :  exceeds budget of );
                hasErrors = true;
            }
        }
    }

    // Validate mobile metrics
    if (report.mobile) {
        const budgets = performanceBudgets.mobile;
        for (const [key, value] of Object.entries(budgets)) {
            if (report.mobile[key] > value) {
                console.error(❌ :  exceeds budget of );
                hasErrors = true;
            }
        }
    }

    if (!hasErrors) {
        console.log('✅ Performance validation passed! All metrics within budget.');
    } else {
        console.error('❌ Performance validation failed!');
        process.exit(1);
    }
}

// Command line interface
if (require.main === module) {
    validatePerformance();
}

module.exports = { validatePerformance };
