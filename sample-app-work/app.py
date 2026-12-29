from flask import Flask, jsonify
import os
import time

app = Flask(__name__)

@app.route('/')
def hello():
    return jsonify({
        'message': 'Hello from Updated DevOps Lab!',
        'version': os.environ.get('APP_VERSION', '1.0.0'),
        'timestamp': int(time.time())
    })

@app.route('/health')
def health():
    return jsonify({'status': 'healthy'}), 200

@app.route('/metrics')
def metrics():
    return jsonify({
        'requests_total': 100,
        'response_time_seconds': 0.1
    })

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000, debug=False)
