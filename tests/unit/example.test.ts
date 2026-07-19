/**
 * Unit Test Example
 * Testing a simple utility function
 */

describe('Utility Functions', () => {
  test('should capitalize first letter of string', () => {
    const capitalize = (str: string) => str.charAt(0).toUpperCase() + str.slice(1);
    expect(capitalize('hello')).toBe('Hello');
    expect(capitalize('world')).toBe('World');
    expect(capitalize('')).toBe('');
  });

  test('should format date correctly', () => {
    const formatDate = (date: Date) => {
      return date.toISOString().split('T')[0];
    };
    const date = new Date('2024-01-15');
    expect(formatDate(date)).toBe('2024-01-15');
  });

  test('should validate email format', () => {
    const isValidEmail = (email: string) => {
      const regex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
      return regex.test(email);
    };
    expect(isValidEmail('test@example.com')).toBe(true);
    expect(isValidEmail('invalid-email')).toBe(false);
    expect(isValidEmail('test@')).toBe(false);
  });
});

/**
 * Backend Unit Test Example
 * Testing authentication service
 */
describe('Authentication Service', () => {
  let authService: any;

  beforeEach(() => {
    // Mock auth service
    authService = {
      login: jest.fn().mockResolvedValue({ token: 'mock-token', user: { id: '1', email: 'test@example.com' } }),
      register: jest.fn().mockResolvedValue({ id: '2', email: 'new@example.com' }),
      validateToken: jest.fn().mockReturnValue(true)
    };
  });

  test('should login user with valid credentials', async () => {
    const result = await authService.login('test@example.com', 'password123');
    expect(result).toHaveProperty('token');
    expect(result).toHaveProperty('user');
    expect(result.user.email).toBe('test@example.com');
  });

  test('should register new user', async () => {
    const result = await authService.register('new@example.com', 'password123');
    expect(result).toHaveProperty('id');
    expect(result.email).toBe('new@example.com');
  });

  test('should validate JWT token', () => {
    const isValid = authService.validateToken('valid-token');
    expect(isValid).toBe(true);
  });
});
