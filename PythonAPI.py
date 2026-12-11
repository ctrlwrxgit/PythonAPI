
from flask import Flask, render_template

app = Flask(__name__)

@app.route("/")
def home():
    return render_template("index.html")

@app.route('/hello', methods=['GET'])
def hello():
    return "Hello World"

@app.route('/hello2', methods=['GET'])
def hello2():
    return "Hello World2"

@app.route('/hello3', methods=['GET'])
def hello3():
    return "Hello World3"

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5001, debug=False)
