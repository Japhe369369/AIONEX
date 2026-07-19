import axios from 'axios';

const apiClient = axios.create({
  baseURL: import.meta.env.VITE_API_URL || '/api',
  headers: {
    'Content-Type': 'application/json',
  },
});

apiClient.interceptors.request.use((config) => {
  const token = localStorage.getItem('authToken');
  if (token) {
    config.headers.Authorization = Bearer ;
  }
  return config;
});

export const api = {
  healthCheck: () => apiClient.get('/health').then(res => res.data),
  
  login: (email: string, password: string) =>
    apiClient.post('/auth/login', { email, password }).then(res => res.data),
  
  getDashboardData: () =>
    apiClient.get('/dashboard').then(res => res.data),
  
  getAIResponse: (prompt: string) =>
    apiClient.post('/ai/predict', { prompt }).then(res => res.data),
};
