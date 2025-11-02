# Flask Calculator Web Application

![Python](https://img.shields.io/badge/Python-3.8+-blue)
![Flask](https://img.shields.io/badge/Flask-2.0+-green)
![License](https://img.shields.io/badge/License-MIT-yellow)

A simple yet elegant web-based calculator built with Flask and HTML/CSS. Perform basic arithmetic operations through a clean, user-friendly interface.

## 📋 Table of Contents
- [Features](#features)
- [Demo](#demo)
- [Installation](#installation)
- [Usage](#usage)
- [Project Structure](#project-structure)
- [Technologies Used](#technologies-used)

## ✨ Features

- ➕ **Addition** - Add two numbers
- ➖ **Subtraction** - Subtract one number from another
- ✖️ **Multiplication** - Multiply two numbers
- ➗ **Division** - Divide with zero-division error handling
- 🎨 **Clean UI** - Modern and responsive design
- ⚠️ **Error Handling** - Graceful handling of invalid inputs
- 📱 **Responsive** - Works on desktop and mobile devices

## 🖼️ Demo

The calculator provides:
- Simple input fields for two numbers
- Dropdown to select operation (+, -, *, /)
- Real-time result display
- Error messages for invalid operations

## 🚀 Installation

### Prerequisites
- Python 3.8 or higher
- pip (Python package manager)

### Setup

1. **Clone the repository**
```bash
git clone https://github.com/umair-aziz025/flask-calculator-app.git
cd flask-calculator-app
```

2. **Create virtual environment (Optional but recommended)**
```bash
python -m venv venv
# Windows
venv\Scripts\activate
# Linux/Mac
source venv/bin/activate
```

3. **Install Flask**
```bash
pip install flask
```

4. **Run the application**
```bash
python app.py
```

5. **Access the calculator**
Open your browser and navigate to: `http://localhost:5000`

## 📖 Usage

### Performing Calculations

1. Navigate to `http://localhost:5000`
2. Click on "Calculator" from the home page
3. Enter the first number
4. Enter the second number
5. Select an operation (+, -, *, /)
6. Click "Calculate" to see the result

### Supported Operations

| Operation | Symbol | Example |
|-----------|--------|---------|
| Addition | + | 5 + 3 = 8 |
| Subtraction | - | 10 - 4 = 6 |
| Multiplication | * | 7 * 6 = 42 |
| Division | / | 20 / 4 = 5 |

### Error Handling

The calculator handles:
- **Division by Zero**: Displays "Cannot divide by zero"
- **Invalid Input**: Shows "Invalid input" for non-numeric values
- **Empty Fields**: Prompts user to enter values

## 📁 Project Structure

```
flask-calculator-app/
├── app.py                   # Main Flask application
├── templates/               # HTML templates
│   ├── index.html          # Home page
│   └── calculator.html     # Calculator interface
├── static/                  # Static files (if any)
│   └── css/                # Stylesheets
└── README.md               # This file
```

## 🛠️ Technologies Used

- **Backend**: Flask (Python web framework)
- **Frontend**: HTML5, CSS3
- **Template Engine**: Jinja2 (Flask's default)
- **Language**: Python 3.8+

## 💻 Code Highlights

### Flask Route Handler
```python
@app.route('/calculator', methods=['GET', 'POST'])
def calculator():
    result = None
    error = ''
    
    if request.method == 'POST':
        try:
            n1 = float(request.form.get('num1'))
            n2 = float(request.form.get('num2'))
            operator = request.form.get('operator')
            
            if operator == '/':
                if n2 == 0:
                    error = 'Cannot divide by zero.'
                else:
                    result = n1 / n2
            # ... other operations
        except ValueError:
            error = 'Invalid input.'
    
    return render_template('calculator.html', result=result, error=error)
```

## 🎨 Customization

### Styling
Modify `static/css/styles.css` to customize the appearance:
- Change colors
- Adjust button sizes
- Modify fonts
- Add animations

### Adding Features
Extend functionality by:
- Adding more mathematical operations (power, square root, etc.)
- Implementing calculation history
- Adding keyboard shortcuts
- Creating a scientific calculator mode

## 🚀 Deployment

### Local Development
```bash
python app.py
```

### Production Deployment

**Using Gunicorn:**
```bash
pip install gunicorn
gunicorn -w 4 -b 0.0.0.0:5000 app:app
```

**Using Docker:**
```dockerfile
FROM python:3.9-slim
WORKDIR /app
COPY requirements.txt .
RUN pip install -r requirements.txt
COPY . .
CMD ["python", "app.py"]
```

## 🐛 Troubleshooting

### Port Already in Use
If port 5000 is busy, modify `app.py`:
```python
if __name__ == '__main__':
    app.run(debug=True, port=8080)  # Use different port
```

### Template Not Found
Ensure `templates/` directory exists with `calculator.html`

### Flask Not Installed
```bash
pip install --upgrade flask
```

## 📝 License

This project is open source and available under the MIT License.

## 👤 Author

**Umair Aziz**
- GitHub: [@umair-aziz025](https://github.com/umair-aziz025)

## 🤝 Contributing

Contributions, issues, and feature requests are welcome!

Feel free to check [issues page](../../issues).

## ⭐ Show your support

Give a ⭐️ if this project helped you!

## 📚 Learning Resources

- [Flask Documentation](https://flask.palletsprojects.com/)
- [Python Official Docs](https://docs.python.org/3/)
- [HTML/CSS Basics](https://www.w3schools.com/)

---

**Made with ❤️ using Flask**