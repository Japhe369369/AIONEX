const Minio = require('minio');

const minioClient = new Minio.Client({
  endPoint: 'localhost',
  port: 9000,
  accessKey: 'admin',
  secretKey: 'StrongPassword123',
  useSSL: false,
});

async function testMinio() {
  try {
    // 1. List buckets
    const buckets = await minioClient.listBuckets();
    console.log('✅ Connected to MinIO!');
    console.log('📋 Buckets:', buckets.map(b => b.name).join(', '));

    // 2. Upload a test file
    const testContent = 'Hello MinIO! This is a test file.';
    const fileName = 'test-backend.txt';
    await minioClient.putObject('images', fileName, testContent);
    console.log('✅ File uploaded:', fileName);

    // 3. Check if file exists
    const stat = await minioClient.statObject('images', fileName);
    console.log('✅ File exists! Size:', stat.size, 'bytes');

    // 4. Get presigned URL
    const url = await minioClient.presignedGetObject('images', fileName, 3600);
    console.log('✅ Presigned URL generated');

    // 5. Download the file
    const dataStream = await minioClient.getObject('images', fileName);
    let data = '';
    dataStream.on('data', (chunk) => data += chunk.toString());
    dataStream.on('end', () => {
      console.log('✅ File downloaded:', data);
    });

    // 6. Delete the file
    await minioClient.removeObject('images', fileName);
    console.log('✅ File deleted');

    console.log('\n🎉 All MinIO tests passed!');
    process.exit(0);
  } catch (error) {
    console.error('❌ MinIO test failed:', error.message);
    process.exit(1);
  }
}

testMinio();
