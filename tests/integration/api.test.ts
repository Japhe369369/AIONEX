/**
 * Integration Test Example
 * Testing API endpoints with database
 */

import request from 'supertest';
import { app } from '../../services/backend/src/app';

describe('API Integration Tests', () => {
  let authToken: string;
  let userId: string;

  beforeAll(async () => {
    // Setup test database
    // Create test user
    const response = await request(app)
      .post('/auth/register')
      .send({
        email: 'test@example.com',
        password: 'Test123!',
        firstName: 'Test',
        lastName: 'User'
      });
    authToken = response.body.token;
    userId = response.body.user.id;
  });

  afterAll(async () => {
    // Cleanup test database
    await request(app)
      .delete(/api/users/)
      .set('Authorization', Bearer );
  });

  describe('Authentication Endpoints', () => {
    test('should register new user', async () => {
      const response = await request(app)
        .post('/auth/register')
        .send({
          email: 'newuser@example.com',
          password: 'Test123!',
          firstName: 'New',
          lastName: 'User'
        });
      expect(response.status).toBe(201);
      expect(response.body).toHaveProperty('token');
      expect(response.body.user.email).toBe('newuser@example.com');
    });

    test('should login user', async () => {
      const response = await request(app)
        .post('/auth/login')
        .send({
          email: 'test@example.com',
          password: 'Test123!'
        });
      expect(response.status).toBe(200);
      expect(response.body).toHaveProperty('token');
      expect(response.body.user.email).toBe('test@example.com');
    });

    test('should fail login with invalid credentials', async () => {
      const response = await request(app)
        .post('/auth/login')
        .send({
          email: 'test@example.com',
          password: 'wrongpassword'
        });
      expect(response.status).toBe(401);
      expect(response.body).toHaveProperty('error');
    });
  });

  describe('User Endpoints', () => {
    test('should get current user profile', async () => {
      const response = await request(app)
        .get('/auth/me')
        .set('Authorization', Bearer );
      expect(response.status).toBe(200);
      expect(response.body.email).toBe('test@example.com');
    });

    test('should update user profile', async () => {
      const response = await request(app)
        .put(/api/users/)
        .set('Authorization', Bearer )
        .send({
          firstName: 'Updated',
          lastName: 'Name'
        });
      expect(response.status).toBe(200);
      expect(response.body.firstName).toBe('Updated');
    });
  });

  describe('AI Endpoints', () => {
    test('should get AI prediction', async () => {
      const response = await request(app)
        .post('/api/ai/predict')
        .set('Authorization', Bearer )
        .send({
          modelId: 'test-model',
          input: { text: 'Hello AI' }
        });
      expect(response.status).toBe(200);
      expect(response.body).toHaveProperty('output');
      expect(response.body).toHaveProperty('confidence');
    });

    test('should handle invalid input', async () => {
      const response = await request(app)
        .post('/api/ai/predict')
        .set('Authorization', Bearer )
        .send({});
      expect(response.status).toBe(400);
      expect(response.body).toHaveProperty('error');
    });
  });
});
