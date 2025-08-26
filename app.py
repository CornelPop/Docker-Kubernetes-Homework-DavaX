from flask import Flask

app = Flask(__name__)

@app.get("/")
def hello():
    return "Hello, World from Flask and Cornel inside Docker!"

if __name__ == "__main__":
    # Listen on all interfaces so Docker/Kubernetes can reach it
    app.run(host="0.0.0.0", port=5000)
