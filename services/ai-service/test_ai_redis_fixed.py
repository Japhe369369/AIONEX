import redis
import json
import time

# Connect to Redis with older protocol
redis_client = redis.Redis(
    host='localhost',
    port=6379,
    db=0,
    decode_responses=True,
    protocol=2  # Use older protocol for compatibility
)

def test_redis():
    try:
        # Test connection
        print('🔍 Testing Redis connection...')
        redis_client.ping()
        print('✅ Redis connected!')

        # Test cache set/get
        print('\n📝 Testing cache operations...')
        test_key = 'ai:test:response'
        test_data = {
            'model': 'test-model',
            'response': 'Hello from AI Service!',
            'timestamp': time.time()
        }
        
        # Set cache with expiry (60 seconds)
        redis_client.setex(test_key, 60, json.dumps(test_data))
        print('✅ Cache set successfully')

        # Get cache
        cached = redis_client.get(test_key)
        if cached:
            data = json.loads(cached)
            print('✅ Cache retrieved successfully')
            print(f'   Data: {data}')

        # Test cache expiry
        print('\n⏳ Testing cache expiry...')
        ttl = redis_client.ttl(test_key)
        print(f'   TTL: {ttl} seconds')

        # Delete cache
        redis_client.delete(test_key)
        print('✅ Cache deleted')

        # Test rate limiting
        print('\n🚦 Testing rate limiting...')
        rate_key = 'rate:test:127.0.0.1'
        for i in range(5):
            count = redis_client.incr(rate_key)
            if count == 1:
                redis_client.expire(rate_key, 10)
            print(f'   Request {i+1}: count={count}')
        
        # Clean up
        redis_client.delete(rate_key)
        print('✅ Rate limiting test passed')

        print('\n🎉 All Redis tests passed!')
        
    except Exception as e:
        print(f'❌ Redis test failed: {e}')

if __name__ == '__main__':
    test_redis()
