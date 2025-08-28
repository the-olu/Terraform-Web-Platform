from flask import Flask, jsonify, request
import mysql.connector
import os

app = Flask(__name__)

# Load DB connection info from environment variables
DB_HOST = os.getenv("DB_HOST", "localhost")
DB_USER = os.getenv("DB_USER", "dbadmin")
DB_PASSWORD = os.getenv("DB_PASSWORD", "password")
DB_NAME = os.getenv("DB_NAME", "appdb")

def get_connection():
    return mysql.connector.connect(
        host=DB_HOST,
        user=DB_USER,
        password=DB_PASSWORD,
        database=DB_NAME
    )

@app.route("/")
def index():
    return jsonify({
        "message": "Hello from Python Flask + MySQL VMSS app!",
        "db_host": DB_HOST
    })

@app.route("/health")
def health():
    return "OK", 200

@app.route("/users", methods=["GET", "POST"])
def users():
    conn = get_connection()
    cursor = conn.cursor(dictionary=True)

    if request.method == "POST":
        data = request.get_json()
        cursor.execute("INSERT INTO users (name) VALUES (%s)", (data["name"],))
        conn.commit()
        return jsonify({"message": "User added"}), 201

    cursor.execute("SELECT id, name FROM users")
    rows = cursor.fetchall()
    return jsonify(rows)

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=8000)
