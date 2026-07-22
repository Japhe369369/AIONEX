"""
Sample unit tests for AI Service.
"""

import pytest
from fastapi.testclient import TestClient
from app.main import app


def test_health_endpoint():
    """Test the health check endpoint."""
    client = TestClient(app)
    response = client.get("/api/v1/health")
    assert response.status_code == 200
    data = response.json()
    assert data["status"] == "healthy"


def test_root_endpoint():
    """Test the root endpoint."""
    client = TestClient(app)
    response = client.get("/")
    assert response.status_code == 200
    data = response.json()
    assert "service" in data
    assert "version" in data


@pytest.mark.skip(reason="No database configured for CI")
def test_database_connection():
    """Test database connection (skipped in CI)."""
    pass
