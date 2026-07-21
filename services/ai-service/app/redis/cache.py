\"\"\"
Redis cache utilities for AIONEX AI Service.
\"\"\"

import json
import hashlib
from typing import Optional, Any, Callable
from functools import wraps
import asyncio
from datetime import timedelta
from .client import RedisClient


class RedisCache:
    \"\"\"Redis cache wrapper.\"\"\"

    def __init__(self, client: RedisClient, default_ttl: int = 300):
        self.client = client
        self.default_ttl = default_ttl

    async def get(self, key: str) -> Optional[Any]:
        \"\"\"Get a value from cache.\"\"\"
        return await self.client.get(key)

    async def set(
        self,
        key: str,
        value: Any,
        ttl: Optional[int] = None
    ) -> bool:
        \"\"\"Set a value in cache.\"\"\"
        if ttl is None:
            ttl = self.default_ttl
        return await self.client.set(key, value, ttl)

    async def delete(self, key: str) -> int:
        \"\"\"Delete a value from cache.\"\"\"
        return await self.client.delete(key)

    async def exists(self, key: str) -> bool:
        \"\"\"Check if a key exists in cache.\"\"\"
        return await self.client.exists(key)

    async def clear(self) -> bool:
        \"\"\"Clear all cache.\"\"\"
        return await self.client.flushdb()

    def generate_key(self, prefix: str, *args, **kwargs) -> str:
        \"\"\"Generate a cache key from arguments.\"\"\"
        key_parts = [prefix]
        for arg in args:
            key_parts.append(str(arg))
        for k, v in sorted(kwargs.items()):
            key_parts.append(f"{k}:{v}")
        key = ":".join(key_parts)
        if len(key) > 200:
            key = f"{prefix}:{hashlib.md5(key.encode()).hexdigest()[:16]}"
        return key


def cached(
    ttl: Optional[int] = None,
    prefix: Optional[str] = None,
    key_generator: Optional[Callable] = None
):
    \"\"\"
    Decorator to cache function results.
    
    Args:
        ttl: Time to live in seconds
        prefix: Cache key prefix
        key_generator: Custom key generator function
    \"\"\"
    def decorator(func):
        @wraps(func)
        async def wrapper(*args, **kwargs):
            # Get Redis cache instance
            cache = args[0].cache if hasattr(args[0], 'cache') else None
            if not cache:
                return await func(*args, **kwargs)
            
            # Generate cache key
            if key_generator:
                key = key_generator(*args, **kwargs)
            else:
                key_prefix = prefix or f"{func.__module__}.{func.__name__}"
                key = cache.generate_key(key_prefix, *args[1:], **kwargs)
            
            # Try to get from cache
            cached_value = await cache.get(key)
            if cached_value is not None:
                return cached_value
            
            # Execute function
            result = await func(*args, **kwargs)
            
            # Cache the result
            await cache.set(key, result, ttl)
            
            return result
        return wrapper
    return decorator
