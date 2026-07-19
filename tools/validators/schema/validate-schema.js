#!/usr/bin/env node

/**
 * AIONEX Schema Validator
 * Validates JSON schemas for API responses
 */

const fs = require('fs');
const path = require('path');
const Ajv = require('ajv');

const ajv = new Ajv({ allErrors: true });

// Load schema
function validateSchema(schemaFile, dataFile) {
    const schema = JSON.parse(fs.readFileSync(schemaFile, 'utf8'));
    const data = JSON.parse(fs.readFileSync(dataFile, 'utf8'));

    const validate = ajv.compile(schema);
    const valid = validate(data);

    if (!valid) {
        console.error('❌ Validation failed!');
        console.error(validate.errors);
        process.exit(1);
    }

    console.log('✅ Schema validation passed!');
}

// Command line interface
if (require.main === module) {
    const schemaFile = process.argv[2];
    const dataFile = process.argv[3];

    if (!schemaFile || !dataFile) {
        console.error('Usage: node validate-schema.js <schema.json> <data.json>');
        process.exit(1);
    }

    validateSchema(schemaFile, dataFile);
}

module.exports = { validateSchema };
