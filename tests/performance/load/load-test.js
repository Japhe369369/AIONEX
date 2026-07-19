/**
 * Performance Test Example
 * Using k6 for load testing
 */

import http from 'k6/http';
import { sleep, check } from 'k6';

export const options = {
  stages: [
    { duration: '30s', target: 20 },  // Ramp up to 20 users
    { duration: '1m', target: 20 },   // Stay at 20 users
    { duration: '30s', target: 0 },   // Ramp down to 0
  ],
  thresholds: {
    http_req_duration: ['p(95)<500'], // 95% of requests < 500ms
    http_req_failed: ['rate<0.01'],   // Error rate < 1%
  },
};

export default function () {
  // Login
  const loginPayload = JSON.stringify({
    email: 'test@example.com',
    password: 'Test123!',
  });

  const loginResponse = http.post(
    'http://localhost:3000/auth/login',
    loginPayload,
    {
      headers: { 'Content-Type': 'application/json' },
    }
  );

  check(loginResponse, {
    'login successful': (r) => r.status === 200,
  });

  const token = JSON.parse(loginResponse.body).token;

  // Get user profile
  const profileResponse = http.get(
    'http://localhost:3000/auth/me',
    {
      headers: {
        'Authorization': Bearer ,
        'Content-Type': 'application/json',
      },
    }
  );

  check(profileResponse, {
    'profile retrieved': (r) => r.status === 200,
  });

  // Make AI prediction
  const predictPayload = JSON.stringify({
    modelId: 'sentiment-analysis',
    input: { text: 'This is a test message for performance testing.' },
  });

  const predictResponse = http.post(
    'http://localhost:3000/api/ai/predict',
    predictPayload,
    {
      headers: {
        'Authorization': Bearer ,
        'Content-Type': 'application/json',
      },
    }
  );

  check(predictResponse, {
    'prediction successful': (r) => r.status === 200,
    'prediction time < 500ms': (r) => r.timings.duration < 500,
  });

  sleep(1);
}

// Load test configuration
export const loadTestOptions = {
  stages: [
    { duration: '2m', target: 100 },  // Ramp up to 100 users
    { duration: '5m', target: 100 },  // Stay at 100 users
    { duration: '2m', target: 200 },  // Spike to 200 users
    { duration: '5m', target: 200 },  // Stay at 200 users
    { duration: '2m', target: 0 },    // Ramp down
  ],
  thresholds: {
    http_req_duration: ['p(95)<1000'],
    http_req_failed: ['rate<0.02'],
  },
};

// Stress test configuration
export const stressTestOptions = {
  stages: [
    { duration: '1m', target: 50 },
    { duration: '2m', target: 100 },
    { duration: '2m', target: 200 },
    { duration: '2m', target: 500 },
    { duration: '2m', target: 1000 },
    { duration: '1m', target: 0 },
  ],
  thresholds: {
    http_req_duration: ['p(95)<2000'],
    http_req_failed: ['rate<0.05'],
  },
};
