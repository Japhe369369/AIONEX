\"\"\"
Redis client for AIONEX AI Service.
\"\"\"

import os
import json
import asyncio
from typing import Optional, Any, Dict, List, Union
from datetime import timedelta
import redis.asyncio as redis
from redis.asyncio import Redis
from redis.exceptions import RedisError
import logging

logger = logging.getLogger(__name__)


class RedisClient:
    \"\"\"Redis client wrapper.\"\"\"

    _instance: Optional['RedisClient'] = None
    _client: Optional[Redis] = None

    def __new__(cls):
        if cls._instance is None:
            cls._instance = super().__new__(cls)
        return cls._instance

    def __init__(self):
        self._connected = False
        self._config = {
            'host': os.getenv('REDIS_HOST', 'localhost'),
            'port': int(os.getenv('REDIS_PORT', 6379)),
            'password': os.getenv('REDIS_PASSWORD', None),
            'db': int(os.getenv('REDIS_DB', 0)),
            'decode_responses': True,
            'retry_on_timeout': True,
            'socket_keepalive': True,
            'socket_connect_timeout': 5,
            'socket_timeout': 5,
            'health_check_interval': 30,
            'max_connections': int(os.getenv('REDIS_MAX_CONNECTIONS', 10)),
        }

    async def connect(self) -> None:
        \"\"\"Establish connection to Redis.\"\"\"
        if self._connected and self._client:
            return

        try:
            self._client = redis.Redis(**self._config)
            await self._client.ping()
            self._connected = True
            logger.info(f"Connected to Redis at {self._config['host']}:{self._config['port']}")
        except Exception as e:
            logger.error(f"Failed to connect to Redis: {e}")
            raise

    async def disconnect(self) -> None:
        \"\"\"Close Redis connection.\"\"\"
        if self._client:
            await self._client.close()
            self._connected = False
            logger.info("Redis connection closed")

    def get_client(self) -> Redis:
        \"\"\"Get the Redis client instance.\"\"\"
        return self._client

    async def ping(self) -> bool:
        \"\"\"Check if Redis is alive.\"\"\"
        try:
            if not self._connected:
                await self.connect()
            return await self._client.ping() == b'PONG'
        except Exception:
            return False

    # =============================================
    # STRING OPERATIONS
    # =============================================

    async def set(
        self,
        key: str,
        value: Any,
        ttl: Optional[int] = None,
        nx: bool = False,
        xx: bool = False
    ) -> bool:
        \"\"\"
        Set a key with value.
        
        Args:
            key: The key to set
            value: The value to store
            ttl: Time to live in seconds
            nx: Only set if key does not exist
            xx: Only set if key exists
        \"\"\"
        try:
            if not self._connected:
                await self.connect()
            
            value_str = json.dumps(value) if not isinstance(value, str) else value
            
            if ttl:
                result = await self._client.setex(key, ttl, value_str)
            else:
                result = await self._client.set(key, value_str, nx=nx, xx=xx)
            return result is not None or result is True
        except RedisError as e:
            logger.error(f"Redis set error: {e}")
            return False

    async def get(self, key: str) -> Optional[Any]:
        \"\"\"Get a value by key.\"\"\"
        try:
            if not self._connected:
                await self.connect()
            
            value = await self._client.get(key)
            if value is None:
                return None
            
            try:
                return json.loads(value)
            except (json.JSONDecodeError, TypeError):
                return value
        except RedisError as e:
            logger.error(f"Redis get error: {e}")
            return None

    async def delete(self, *keys: str) -> int:
        \"\"\"Delete one or more keys.\"\"\"
        try:
            if not self._connected:
                await self.connect()
            return await self._client.delete(*keys)
        except RedisError as e:
            logger.error(f"Redis delete error: {e}")
            return 0

    async def exists(self, key: str) -> bool:
        \"\"\"Check if a key exists.\"\"\"
        try:
            if not self._connected:
                await self.connect()
            return await self._client.exists(key) > 0
        except RedisError as e:
            logger.error(f"Redis exists error: {e}")
            return False

    async def expire(self, key: str, ttl: int) -> bool:
        \"\"\"Set expiration on a key.\"\"\"
        try:
            if not self._connected:
                await self.connect()
            return await self._client.expire(key, ttl)
        except RedisError as e:
            logger.error(f"Redis expire error: {e}")
            return False

    # =============================================
    # HASH OPERATIONS
    # =============================================

    async def hset(self, key: str, field: str, value: Any) -> int:
        \"\"\"Set a field in a hash.\"\"\"
        try:
            if not self._connected:
                await self.connect()
            value_str = json.dumps(value) if not isinstance(value, str) else value
            return await self._client.hset(key, field, value_str)
        except RedisError as e:
            logger.error(f"Redis hset error: {e}")
            return 0

    async def hget(self, key: str, field: str) -> Optional[Any]:
        \"\"\"Get a field from a hash.\"\"\"
        try:
            if not self._connected:
                await self.connect()
            value = await self._client.hget(key, field)
            if value is None:
                return None
            try:
                return json.loads(value)
            except (json.JSONDecodeError, TypeError):
                return value
        except RedisError as e:
            logger.error(f"Redis hget error: {e}")
            return None

    async def hgetall(self, key: str) -> Dict[str, Any]:
        \"\"\"Get all fields from a hash.\"\"\"
        try:
            if not self._connected:
                await self.connect()
            result = await self._client.hgetall(key)
            parsed = {}
            for field, value in result.items():
                try:
                    parsed[field] = json.loads(value)
                except (json.JSONDecodeError, TypeError):
                    parsed[field] = value
            return parsed
        except RedisError as e:
            logger.error(f"Redis hgetall error: {e}")
            return {}

    # =============================================
    # LIST OPERATIONS
    # =============================================

    async def lpush(self, key: str, *values: Any) -> int:
        \"\"\"Push values to the left of a list.\"\"\"
        try:
            if not self._connected:
                await self.connect()
            str_values = [
                json.dumps(v) if not isinstance(v, str) else v
                for v in values
            ]
            return await self._client.lpush(key, *str_values)
        except RedisError as e:
            logger.error(f"Redis lpush error: {e}")
            return 0

    async def rpush(self, key: str, *values: Any) -> int:
        \"\"\"Push values to the right of a list.\"\"\"
        try:
            if not self._connected:
                await self.connect()
            str_values = [
                json.dumps(v) if not isinstance(v, str) else v
                for v in values
            ]
            return await self._client.rpush(key, *str_values)
        except RedisError as e:
            logger.error(f"Redis rpush error: {e}")
            return 0

    async def lpop(self, key: str) -> Optional[Any]:
        \"\"\"Pop a value from the left of a list.\"\"\"
        try:
            if not self._connected:
                await self.connect()
            value = await self._client.lpop(key)
            if value is None:
                return None
            try:
                return json.loads(value)
            except (json.JSONDecodeError, TypeError):
                return value
        except RedisError as e:
            logger.error(f"Redis lpop error: {e}")
            return None

    async def rpop(self, key: str) -> Optional[Any]:
        \"\"\"Pop a value from the right of a list.\"\"\"
        try:
            if not self._connected:
                await self.connect()
            value = await self._client.rpop(key)
            if value is None:
                return None
            try:
                return json.loads(value)
            except (json.JSONDecodeError, TypeError):
                return value
        except RedisError as e:
            logger.error(f"Redis rpop error: {e}")
            return None

    # =============================================
    # SET OPERATIONS
    # =============================================

    async def sadd(self, key: str, *members: Any) -> int:
        \"\"\"Add members to a set.\"\"\"
        try:
            if not self._connected:
                await self.connect()
            str_members = [
                json.dumps(m) if not isinstance(m, str) else m
                for m in members
            ]
            return await self._client.sadd(key, *str_members)
        except RedisError as e:
            logger.error(f"Redis sadd error: {e}")
            return 0

    async def smembers(self, key: str) -> List[Any]:
        \"\"\"Get all members of a set.\"\"\"
        try:
            if not self._connected:
                await self.connect()
            members = await self._client.smembers(key)
            result = []
            for member in members:
                try:
                    result.append(json.loads(member))
                except (json.JSONDecodeError, TypeError):
                    result.append(member)
            return result
        except RedisError as e:
            logger.error(f"Redis smembers error: {e}")
            return []

    # =============================================
    # UTILITY OPERATIONS
    # =============================================

    async def keys(self, pattern: str = "*") -> List[str]:
        \"\"\"Get all keys matching a pattern.\"\"\"
        try:
            if not self._connected:
                await self.connect()
            return await self._client.keys(pattern)
        except RedisError as e:
            logger.error(f"Redis keys error: {e}")
            return []

    async def flushdb(self) -> bool:
        \"\"\"Clear the current database.\"\"\"
        try:
            if not self._connected:
                await self.connect()
            await self._client.flushdb()
            return True
        except RedisError as e:
            logger.error(f"Redis flushdb error: {e}")
            return False

    async def info(self) -> Dict[str, Any]:
        \"\"\"Get Redis server info.\"\"\"
        try:
            if not self._connected:
                await self.connect()
            return await self._client.info()
        except RedisError as e:
            logger.error(f"Redis info error: {e}")
            return {}
