from flask import Flask, jsonify
import socket

app = Flask(__name__)


@app.route("/")
def home():
    return jsonify({
        "application": "DevOps Lab",
        "version": "1.0.0"
    })


@app.route("/health")
def health():
    return jsonify({
        "status": "healthy"
    }), 200


@app.route("/status")
def status():
    return jsonify({
        "application": "DevOps Lab",
        "server": socket.gethostname(),
        "status": "running"
    }), 200


@app.route("/error")
def error():
    app.logger.error("Falha simulada na aplicacao")

    return jsonify({
        "error": "Internal Server Error"
    }), 500


if __name__ == "__main__":
    app.run(host="127.0.0.1", port=5000)
