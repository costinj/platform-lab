from flask import Flask, request, jsonify
app = Flask(__name__)

@app.route("/health")
def health():
    return "OK", 200

@app.route("/users", methods=["POST"])
def create_user():
    return jsonify({"message": "User created"}), 201

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000)
