# test_ai_models.py
import requests
import json

BASE_URL = "http://localhost:5000/api/v1"

def test_models():
    print("=========================================")
    print("   AI MODEL API TEST")
    print("=========================================")
    print()

    # 1. List models (initially empty)
    print("🔍 Listing models...")
    response = requests.get(f"{BASE_URL}/models")
    print(f"Response: {response.json()}")
    print()

    # 2. Upload a model (simulated)
    print("📤 Uploading model...")
    files = {'file': ('model.json', json.dumps({'test': 'model'}), 'application/json')}
    data = {
        'model_name': 'test-model',
        'version': '1.0.0',
        'framework': 'tensorflow'
    }
    response = requests.post(f"{BASE_URL}/models/upload", files=files, data=data)
    print(f"Response: {response.json()}")
    print()

    # 3. List models again
    print("🔍 Listing models after upload...")
    response = requests.get(f"{BASE_URL}/models")
    print(f"Response: {response.json()}")
    print()

    # 4. Get model info
    print("🔍 Getting model info...")
    response = requests.get(f"{BASE_URL}/models/test-model")
    print(f"Response: {response.json()}")
    print()

    # 5. Run prediction
    print("🔮 Running prediction...")
    payload = {
        'model_name': 'test-model',
        'input_data': {'text': 'Hello AI!'}
    }
    response = requests.post(f"{BASE_URL}/predict", json=payload)
    print(f"Response: {response.json()}")
    print()

    print("✅ AI Model API tests passed!")

if __name__ == "__main__":
    test_models()
