import pytest
import json
import sys
import os

sys.path.insert(0, os.path.join(os.path.dirname(__file__), "..", "app"))
from app import app as flask_app


@pytest.fixture
def client():
    flask_app.config["TESTING"] = True
    with flask_app.test_client() as client:
        yield client


class TestHomeEndpoint:
    def test_home_returns_200(self, client):
        response = client.get("/")
        assert response.status_code == 200

    def test_home_returns_json(self, client):
        response = client.get("/")
        data = json.loads(response.data)
        assert "message" in data
        assert "status" in data
        assert "version" in data

    def test_home_status_is_running(self, client):
        response = client.get("/")
        data = json.loads(response.data)
        assert data["status"] == "running"


class TestHealthEndpoint:
    def test_health_returns_200(self, client):
        response = client.get("/health")
        assert response.status_code == 200

    def test_health_response_body(self, client):
        response = client.get("/health")
        data = json.loads(response.data)
        assert data["status"] == "healthy"


class TestReadinessEndpoint:
    def test_ready_returns_200(self, client):
        response = client.get("/ready")
        assert response.status_code == 200

    def test_ready_response_body(self, client):
        response = client.get("/ready")
        data = json.loads(response.data)
        assert data["status"] == "ready"


class TestEchoEndpoint:
    def test_echo_returns_posted_data(self, client):
        payload = {"key": "value", "number": 42}
        response = client.post(
            "/echo",
            data=json.dumps(payload),
            content_type="application/json"
        )
        assert response.status_code == 200
        data = json.loads(response.data)
        assert data["echo"] == payload

    def test_echo_with_empty_body(self, client):
        response = client.post(
            "/echo",
            data=json.dumps({}),
            content_type="application/json"
        )
        assert response.status_code == 200


class TestMetricsEndpoint:
    def test_metrics_returns_200(self, client):
        response = client.get("/metrics")
        assert response.status_code == 200
