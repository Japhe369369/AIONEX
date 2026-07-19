import { useQuery } from '@tanstack/react-query';
import { api } from '../services/api';

export const HomePage = () => {
  const { data, isLoading } = useQuery({
    queryKey: ['health'],
    queryFn: api.healthCheck,
  });

  return (
    <div className="min-h-screen bg-gradient-to-br from-blue-50 to-indigo-100">
      <div className="container-custom py-20">
        <div className="text-center">
          <h1 className="text-5xl font-bold text-gray-900 mb-4">
            Welcome to AIONEX
          </h1>
          <p className="text-xl text-gray-600 mb-8">
            AI-Powered Cross-Platform Ecosystem
          </p>
          {isLoading ? (
            <div className="flex justify-center">
              <div className="animate-spin rounded-full h-12 w-12 border-b-2 border-blue-600"></div>
            </div>
          ) : (
            <div className="bg-white rounded-lg shadow-lg p-6 max-w-md mx-auto">
              <p className="text-green-600">✓ System Status: Online</p>
              <p className="text-gray-600">Version: 1.0.0</p>
            </div>
          )}
          <div className="mt-8 flex justify-center gap-4">
            <a
              href="/login"
              className="px-6 py-3 bg-blue-600 text-white rounded-lg hover:bg-blue-700 transition"
            >
              Get Started
            </a>
            <a
              href="/dashboard"
              className="px-6 py-3 bg-white text-blue-600 rounded-lg hover:bg-gray-50 transition border border-blue-600"
            >
              Dashboard
            </a>
          </div>
        </div>
      </div>
    </div>
  );
};
