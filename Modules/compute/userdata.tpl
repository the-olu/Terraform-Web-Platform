#cloud-config
package_update: true
packages:
  - python3
  - python3-venv
  - python3-pip
  - nginx
  - mysql-client

write_files:
  # Flask App
  - path: /opt/app/app.py
    permissions: '0644'
    content: |
      from flask import Flask, jsonify, request
      import mysql.connector
      import os

      app = Flask(__name__)

      DB_HOST = os.getenv("DB_HOST", "${db_host}")
      DB_USER = os.getenv("DB_USER", "${db_user}")
      DB_PASSWORD = os.getenv("DB_PASSWORD", "${db_pass}")
      DB_NAME = os.getenv("DB_NAME", "${db_name}")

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
              "message": "Hello from Azure VMSS Flask + MySQL app!",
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

  # Requirements
  - path: /opt/app/requirements.txt
    permissions: '0644'
    content: |
      Flask==3.0.3
      gunicorn==22.0.0
      mysql-connector-python==9.0.0

  # Systemd service
  - path: /etc/systemd/system/app.service
    permissions: '0644'
    content: |
      [Unit]
      Description=Gunicorn - Flask App
      After=network.target

      [Service]
      User=root
      Group=root
      WorkingDirectory=/opt/app
      Environment="DB_HOST=${db_host}"
      Environment="DB_USER=${db_user}"
      Environment="DB_PASSWORD=${db_pass}"
      Environment="DB_NAME=${db_name}"
      Environment="PATH=/opt/app/venv/bin:/usr/bin:/bin"
      ExecStart=/opt/app/venv/bin/gunicorn -w 2 -b 127.0.0.1:8000 app:app
      Restart=always
      StandardOutput=journal
      StandardError=journal

      [Install]
      WantedBy=multi-user.target

  # Nginx config
  - path: /etc/nginx/sites-available/app
    permissions: '0644'
    content: |
      server {
        listen 80 default_server;
        server_name _;

        location / {
          proxy_pass http://127.0.0.1:8000;
          proxy_set_header Host $host;
          proxy_set_header X-Real-IP $remote_addr;
        }
      }

runcmd:
  # Create virtual environment
  - python3 -m venv /opt/app/venv
  - /opt/app/venv/bin/pip install --upgrade pip
  - /opt/app/venv/bin/pip install --ignore-installed -r /opt/app/requirements.txt

  # Create DB + users table if not exists
  - mysql -h ${db_host} -u ${db_user} -p${db_pass} -e "CREATE DATABASE IF NOT EXISTS ${db_name};"
  - mysql -h ${db_host} -u ${db_user} -p${db_pass} -D ${db_name} -e "CREATE TABLE IF NOT EXISTS users (id INT AUTO_INCREMENT PRIMARY KEY, name VARCHAR(100));"

  # Enable and start app
  - systemctl daemon-reload
  - systemctl enable app
  - systemctl restart app

  # Enable Nginx
  - ln -sf /etc/nginx/sites-available/app /etc/nginx/sites-enabled/default
  - systemctl restart nginx
