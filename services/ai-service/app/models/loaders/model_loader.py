# app/models/loaders/model_loader.py
import os
import json
import logging
from typing import Optional, Dict, Any
from minio import Minio
from app.core.config import settings
from app.storage.client import get_minio_client

logger = logging.getLogger(__name__)

class ModelLoader:
    \"\"\"Load AI models from MinIO storage\"\"\"

    def __init__(self):
        self.minio_client = get_minio_client()
        self.models_bucket = settings.MINIO_BUCKET_MODELS
        self.model_path = settings.AI_MODEL_PATH

    def load_model(self, model_name: str, version: str = 'latest') -> Optional[Dict[str, Any]]:
        \"\"\"Load a model from MinIO\"\"\"
        try:
            # Construct the model path
            if version == 'latest':
                version = self._get_latest_version(model_name)

            object_name = f"{model_name}/{version}/model.json"

            # Download model metadata
            response = self.minio_client.client.get_object(
                self.models_bucket,
                object_name
            )
            model_data = json.loads(response.read().decode('utf-8'))
            response.close()
            response.release_conn()

            logger.info(f"Loaded model: {model_name} v{version}")
            return model_data

        except Exception as e:
            logger.error(f"Failed to load model {model_name}: {e}")
            return None

    def load_model_file(self, model_name: str, file_name: str, version: str = 'latest') -> Optional[bytes]:
        \"\"\"Load a model file from MinIO\"\"\"
        try:
            if version == 'latest':
                version = self._get_latest_version(model_name)

            object_name = f"{model_name}/{version}/{file_name}"

            response = self.minio_client.client.get_object(
                self.models_bucket,
                object_name
            )
            content = response.read()
            response.close()
            response.release_conn()

            logger.info(f"Loaded file: {file_name} from {model_name}")
            return content

        except Exception as e:
            logger.error(f"Failed to load file {file_name}: {e}")
            return None

    def list_models(self) -> list:
        \"\"\"List all available models\"\"\"
        try:
            objects = self.minio_client.client.list_objects(
                self.models_bucket,
                prefix='',
                recursive=False
            )
            models = set()
            for obj in objects:
                if obj.object_name:
                    parts = obj.object_name.split('/')
                    if len(parts) > 0:
                        models.add(parts[0])

            return list(models)

        except Exception as e:
            logger.error(f"Failed to list models: {e}")
            return []

    def get_model_versions(self, model_name: str) -> list:
        \"\"\"Get all versions of a model\"\"\"
        try:
            objects = self.minio_client.client.list_objects(
                self.models_bucket,
                prefix=f"{model_name}/",
                recursive=False
            )
            versions = set()
            for obj in objects:
                if obj.object_name:
                    parts = obj.object_name.split('/')
                    if len(parts) > 1:
                        versions.add(parts[1])

            return sorted(list(versions))

        except Exception as e:
            logger.error(f"Failed to get model versions: {e}")
            return []

    def _get_latest_version(self, model_name: str) -> str:
        \"\"\"Get the latest version of a model\"\"\"
        versions = self.get_model_versions(model_name)
        if versions:
            return versions[-1]
        return 'latest'

    def get_model_metadata(self, model_name: str, version: str = 'latest') -> Optional[Dict]:
        \"\"\"Get model metadata\"\"\"
        try:
            if version == 'latest':
                version = self._get_latest_version(model_name)

            object_name = f"{model_name}/{version}/metadata.json"

            response = self.minio_client.client.get_object(
                self.models_bucket,
                object_name
            )
            metadata = json.loads(response.read().decode('utf-8'))
            response.close()
            response.release_conn()

            return metadata

        except Exception as e:
            logger.error(f"Failed to get model metadata: {e}")
            return None
