from flask import Flask, render_template, request

app = Flask(__name__)

@app.route('/')
def index():
    return render_template('index.html')

@app.route('/calculator', methods=['GET', 'POST'])
def calculator():
    result = None
    error = ''
    num1 = request.form.get('num1', '')
    num2 = request.form.get('num2', '')
    operator = request.form.get('operator', '+')
    if request.method == 'POST':
        try:
            n1 = float(num1)
            n2 = float(num2)
            if operator == '+':
                result = n1 + n2
            elif operator == '-':
                result = n1 - n2
            elif operator == '*':
                result = n1 * n2
            elif operator == '/':
                if n2 == 0:
                    error = 'Cannot divide by zero.'
                else:
                    result = n1 / n2
        except ValueError:
            error = 'Invalid input.'
    return render_template('calculator.html', result=result, error=error, num1=num1, num2=num2, operator=operator)

if __name__ == '__main__':
    app.run(debug=True)
