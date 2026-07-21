# app/models/serving/model_serving.py
import logging
import json
import time
from typing import Optional, Dict, Any
from app.models.loaders import ModelLoader
from app.redis.client import get_redis_client

logger = logging.getLogger(__name__)

class ModelServing:
    \"\"\"Serve AI models with caching\"\"\"

    def __init__(self):
        self.model_loader = ModelLoader()
        self.redis_client = get_redis_client()
        self.cache_ttl = 3600  # 1 hour

    def predict(self, model_name: str, input_data: Dict, version: str = 'latest') -> Dict[str, Any]:
        \"\"\"Run prediction using a model\"\"\"
        try:
            # Check cache first
            cache_key = f"model:prediction:{model_name}:{version}:{json.dumps(input_data, sort_keys=True)}"
            cached_result = self.redis_client.get(cache_key)

            if cached_result:
                logger.info(f"Cache hit for {model_name}")
                return json.loads(cached_result)

            # Load model
            model = self.model_loader.load_model(model_name, version)
            if not model:
                return {'error': f'Model {model_name} not found'}

            # Simulate prediction (replace with actual model inference)
            result = {
                'model': model_name,
                'version': version,
                'prediction': 'Sample prediction result',
                'confidence': 0.95,
                'timestamp': time.time()
            }

            # Cache the result
            self.redis_client.setex(cache_key, self.cache_ttl, json.dumps(result))

            logger.info(f"Prediction completed for {model_name}")
            return result

        except Exception as e:
            logger.error(f"Prediction failed: {e}")
            return {'error': str(e)}

    def get_model_info(self, model_name: str, version: str = 'latest') -> Dict:
        \"\"\"Get model information\"\"\"
        try:
            metadata = self.model_loader.get_model_metadata(model_name, version)
            if metadata:
                return {
                    'name': model_name,
                    'version': version,
                    'metadata': metadata,
                    'status': 'available'
                }
            return {
                'name': model_name,
                'version': version,
                'status': 'not_found'
            }

        except Exception as e:
            logger.error(f"Failed to get model info: {e}")
            return {'error': str(e)}

    def list_available_models(self) -> list:
        \"\"\"List all available models\"\"\"
        try:
            models = self.model_loader.list_models()
            result = []
            for model in models:
                versions = self.model_loader.get_model_versions(model)
                result.append({
                    'name': model,
                    'versions': versions,
                    'latest': versions[-1] if versions else None
                })
            return result

        except Exception as e:
            logger.error(f"Failed to list models: {e}")
            return []
