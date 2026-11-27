from flask import Flask, jsonify, request
import os
import logging

app = Flask(__name__)

# Configure logging
logging.basicConfig(level=logging.INFO)
logger = logging.getLogger(__name__)

@app.route("/")
def home():
    logger.info("Home endpoint called")
    return jsonify({
        "message": "Welcome to Lab 2 DevOps App",
        "status": "running",
        "version": os.getenv("APP_VERSION", "1.0.0")
    })

@app.route("/health")
def health():
    return jsonify({"status": "healthy"}), 200

@app.route("/ready")
def ready():
    return jsonify({"status": "ready"}), 200

@app.route("/metrics")
def metrics():
    return jsonify({
        "uptime": "ok",
        "requests_served": 1
    }), 200

@app.route("/echo", methods=["POST"])
def echo():
    data = request.get_json()
    logger.info(f"Echo endpoint called with data: {data}")
    return jsonify({"echo": data}), 200

if __name__ == "__main__":
    port = int(os.getenv("PORT", 5000))
    app.run(host="0.0.0.0", port=port)
