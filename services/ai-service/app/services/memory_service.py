\"\"\"
Memory Service for AIONEX AI.

Manages short-term and long-term memory for AI agents,
including conversation history, user preferences, and context.
\"\"\"

from typing import Dict, List, Any, Optional
from datetime import datetime
import json


class MemoryService:
    \"\"\"Service for managing AI memory and context.\"\"\"

    def __init__(self):
        \"\"\"Initialize the memory service.\"\"\"
        self.short_term_memory = {}
        self.long_term_memory = {}
        self.user_preferences = {}

    async def store_short_term(
        self,
        user_id: str,
        key: str,
        value: Any,
        ttl: int = 3600
    ) -> bool:
        \"\"\"
        Store data in short-term memory.

        Args:
            user_id: User identifier
            key: Memory key
            value: Memory value
            ttl: Time to live in seconds

        Returns:
            bool indicating success
        \"\"\"
        if user_id not in self.short_term_memory:
            self.short_term_memory[user_id] = {}
        self.short_term_memory[user_id][key] = {
            "value": value,
            "expires_at": datetime.utcnow().timestamp() + ttl
        }
        return True

    async def get_short_term(
        self,
        user_id: str,
        key: str
    ) -> Optional[Any]:
        \"\"\"Retrieve data from short-term memory.\"\"\"
        if user_id in self.short_term_memory:
            memory = self.short_term_memory[user_id].get(key)
            if memory:
                # Check if expired
                if memory["expires_at"] < datetime.utcnow().timestamp():
                    del self.short_term_memory[user_id][key]
                    return None
                return memory["value"]
        return None

    async def store_long_term(
        self,
        user_id: str,
        key: str,
        value: Any
    ) -> bool:
        \"\"\"Store data in long-term memory.\"\"\"
        if user_id not in self.long_term_memory:
            self.long_term_memory[user_id] = {}
        self.long_term_memory[user_id][key] = {
            "value": value,
            "updated_at": datetime.utcnow().isoformat()
        }
        return True

    async def get_long_term(
        self,
        user_id: str,
        key: str
    ) -> Optional[Any]:
        \"\"\"Retrieve data from long-term memory.\"\"\"
        if user_id in self.long_term_memory:
            memory = self.long_term_memory[user_id].get(key)
            if memory:
                return memory["value"]
        return None

    async def set_user_preference(
        self,
        user_id: str,
        key: str,
        value: Any
    ) -> bool:
        \"\"\"Set a user preference.\"\"\"
        if user_id not in self.user_preferences:
            self.user_preferences[user_id] = {}
        self.user_preferences[user_id][key] = {
            "value": value,
            "updated_at": datetime.utcnow().isoformat()
        }
        return True

    async def get_user_preference(
        self,
        user_id: str,
        key: str
    ) -> Optional[Any]:
        \"\"\"Get a user preference.\"\"\"
        if user_id in self.user_preferences:
            pref = self.user_preferences[user_id].get(key)
            if pref:
                return pref["value"]
        return None

    async def clear_memory(self, user_id: str) -> bool:
        \"\"\"Clear all memory for a user.\"\"\"
        if user_id in self.short_term_memory:
            del self.short_term_memory[user_id]
        if user_id in self.long_term_memory:
            del self.long_term_memory[user_id]
        if user_id in self.user_preferences:
            del self.user_preferences[user_id]
        return True
