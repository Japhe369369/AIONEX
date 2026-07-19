import { useQuery } from '@tanstack/react-query';
import { api } from '../services/api';

export const DashboardPage = () => {
  const { data } = useQuery({
    queryKey: ['dashboard'],
    queryFn: () => api.getDashboardData(),
  });

  return (
    <div className="p-6">
      <h1 className="text-3xl font-bold text-gray-900 mb-6">Dashboard</h1>
      <div className="grid grid-cols-1 md:grid-cols-3 gap-6">
        <div className="bg-white rounded-lg shadow p-6">
          <h3 className="text-lg font-medium text-gray-900">AI Requests</h3>
          <p className="text-3xl font-bold text-blue-600 mt-2">1,234</p>
          <p className="text-sm text-gray-600">Last 30 days</p>
        </div>
        <div className="bg-white rounded-lg shadow p-6">
          <h3 className="text-lg font-medium text-gray-900">Active Users</h3>
          <p className="text-3xl font-bold text-green-600 mt-2">567</p>
          <p className="text-sm text-gray-600">Currently online</p>
        </div>
        <div className="bg-white rounded-lg shadow p-6">
          <h3 className="text-lg font-medium text-gray-900">Response Time</h3>
          <p className="text-3xl font-bold text-purple-600 mt-2">142ms</p>
          <p className="text-sm text-gray-600">Average latency</p>
        </div>
      </div>
    </div>
  );
};
