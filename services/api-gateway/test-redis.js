const Redis = require('ioredis');

const redis = new Redis({
  host: 'localhost',
  port: 6379,
});

async function testRedis() {
  try {
    // Test connection
    const ping = await redis.ping();
    console.log('✅ Redis connected:', ping);

    // Set a value
    await redis.set('test-key', 'Hello Redis!');
    console.log('✅ Value stored in Redis');

    // Get the value
    const value = await redis.get('test-key');
    console.log('✅ Retrieved value:', value);

    // Set with expiry
    await redis.setex('expiring-key', 10, 'This will expire in 10 seconds');
    console.log('✅ Set expiring key');

    // Get TTL
    const ttl = await redis.ttl('expiring-key');
    console.log('✅ TTL:', ttl, 'seconds');

    // Delete the key
    await redis.del('test-key');
    console.log('✅ Deleted test-key');

    console.log('\n🎉 All Redis tests passed!');
    process.exit(0);
  } catch (error) {
    console.error('❌ Redis test failed:', error.message);
    process.exit(1);
  }
}

testRedis();
