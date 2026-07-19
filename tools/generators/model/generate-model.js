#!/usr/bin/env node

/**
 * AIONEX Model Generator
 * Generates database models with TypeScript
 */

const fs = require('fs');
const path = require('path');

// Get model name from command line
const modelName = process.argv[2];
if (!modelName) {
    console.error('Please provide a model name');
    console.log('Usage: npm run generate:model ModelName');
    process.exit(1);
}

const modelFile = path.join(process.cwd(), 'packages/models/src', ${modelName}.ts);

// Model template
const modelTemplate = 
/**
 *  Model
 * Represents a  in the system
 */

export interface  {
    id: string;
    createdAt: Date;
    updatedAt: Date;
}

export interface CreateDTO {
    // Add creation fields here
}

export interface UpdateDTO {
    // Add update fields here
}

export class Model {
    private data: ;

    constructor(data: ) {
        this.data = data;
    }

    public getId(): string {
        return this.data.id;
    }

    public getCreatedAt(): Date {
        return this.data.createdAt;
    }

    public getUpdatedAt(): Date {
        return this.data.updatedAt;
    }

    public toJSON():  {
        return { ...this.data };
    }
}

// Validation schemas
export const Schema = {
    // Add validation schema here
};
;

// Write file
fs.writeFileSync(modelFile, modelTemplate);

console.log(✅ Model  created successfully!);
console.log(📁 Location: );
