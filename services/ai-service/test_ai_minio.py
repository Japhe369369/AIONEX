from minio import Minio
import io
import json
from datetime import datetime, timedelta

print('=========================================')
print('   AI MINIO INTEGRATION TEST')
print('=========================================')
print()

try:
    print('🔍 Testing MinIO connection...')
    minio_client = Minio(
        'localhost:9000',
        access_key='admin',
        secret_key='StrongPassword123',
        secure=False
    )
    buckets = minio_client.list_buckets()
    print(f'✅ MinIO connected! Buckets: {[b.name for b in buckets]}')

    # Test file upload
    print('\n📤 Testing file upload...')
    test_data = {
        'model': 'test-ai-model',
        'version': '1.0.0',
        'created_at': datetime.now().isoformat(),
        'accuracy': 0.95,
        'description': 'Test AI model for integration testing'
    }
    
    json_data = json.dumps(test_data, indent=2)
    data_stream = io.BytesIO(json_data.encode('utf-8'))
    
    file_name = 'test-ai-model.json'
    minio_client.put_object(
        'models',
        file_name,
        data_stream,
        len(json_data),
        content_type='application/json'
    )
    print(f'✅ File uploaded: {file_name}')

    # Test file exists
    print('\n🔍 Testing file exists...')
    stat = minio_client.stat_object('models', file_name)
    print(f'✅ File exists! Size: {stat.size} bytes')

    # Test file download
    print('\n📥 Testing file download...')
    response = minio_client.get_object('models', file_name)
    content = response.read().decode('utf-8')
    response.close()
    response.release_conn()
    print(f'✅ File downloaded')
    print(f'   Content preview: {content[:100]}...')

    # Test presigned URL - FIXED with timedelta
    print('\n🔗 Testing presigned URL...')
    url = minio_client.presigned_get_object('models', file_name, expires=timedelta(hours=1))
    print(f'✅ Presigned URL generated successfully')
    print(f'   URL length: {len(url)} characters')

    # Test file deletion
    print('\n🗑️ Testing file deletion...')
    minio_client.remove_object('models', file_name)
    print('✅ File deleted')

    print('\n🎉 All MinIO tests passed!')
    
except Exception as e:
    print(f'❌ MinIO test failed: {e}')
    import traceback
    traceback.print_exc()
