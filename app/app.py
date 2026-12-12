
from flask import Flask, jsonify

app = Flask(__name__)

# Homepage
@app.route("/")
def home():
    return """
    <h1>Welcome to DevOps CI/CD Project!</h1>
    <p>My first automated deployment project.</p>
    <p>Application Status: Running</p>
    """

# Health check API
@app.route("/health")
def health():
    return jsonify({
        "status": "healthy",
        "application": "DevOps Flask App"
    })

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000, debug=False)
