# app/redis/cache.py
import json
import logging
from typing import Optional, Any
from app.redis.client import get_redis_client

logger = logging.getLogger(__name__)

class RedisCache:
    def __init__(self):
        self.client = get_redis_client()

    def set(self, key: str, value: Any, ttl: Optional[int] = None) -> bool:
        try:
            data = json.dumps(value)
            if ttl:
                self.client.setex(key, ttl, data)
            else:
                self.client.set(key, data)
            return True
        except Exception as e:
            logger.error(f"Cache set error: {e}")
            return False

    def get(self, key: str) -> Optional[Any]:
        try:
            data = self.client.get(key)
            if data:
                return json.loads(data)
            return None
        except Exception as e:
            logger.error(f"Cache get error: {e}")
            return None

    def delete(self, key: str) -> bool:
        try:
            self.client.delete(key)
            return True
        except Exception as e:
            logger.error(f"Cache delete error: {e}")
            return False

    def exists(self, key: str) -> bool:
        try:
            return bool(self.client.exists(key))
        except Exception as e:
            logger.error(f"Cache exists error: {e}")
            return False

    def ttl(self, key: str) -> int:
        try:
            return self.client.ttl(key)
        except Exception as e:
            logger.error(f"Cache ttl error: {e}")
            return -1

    def clear(self) -> bool:
        try:
            self.client.flushdb()
            return True
        except Exception as e:
            logger.error(f"Cache clear error: {e}")
            return False
