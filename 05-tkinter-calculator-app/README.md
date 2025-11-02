# Tkinter Calculator - Desktop GUI Application

![Python](https://img.shields.io/badge/Python-3.8+-blue)
![Tkinter](https://img.shields.io/badge/GUI-Tkinter-green)
![Platform](https://img.shields.io/badge/Platform-Windows%20%7C%20Linux%20%7C%20Mac-lightgrey)

A feature-rich desktop calculator application built with Python's Tkinter library. Supports basic arithmetic operations, scientific functions, and features a modern dark-themed interface.

## 📋 Table of Contents
- [Features](#features)
- [Screenshots](#screenshots)
- [Installation](#installation)
- [Usage](#usage)
- [Keyboard Shortcuts](#keyboard-shortcuts)
- [Project Structure](#project-structure)
- [Technologies Used](#technologies-used)

## ✨ Features

### Basic Operations
- ➕ **Addition** - Add numbers
- ➖ **Subtraction** - Subtract numbers
- ✖️ **Multiplication** - Multiply numbers
- ➗ **Division** - Divide numbers with zero-division protection

### Advanced Features
- 🔢 **Scientific Functions**
  - Square root (√)
  - Square (x²)
  - Percentage (%)
  - Sign change (+/-)

- 🎨 **User Interface**
  - Modern dark theme
  - Large, clear display
  - Responsive buttons
  - Color-coded buttons (numbers, operations, functions)

- ⌨️ **Keyboard Support**
  - Numeric keypad support
  - Operator keys
  - Enter/Return for equals
  - Backspace for clear

- 🛡️ **Error Handling**
  - Division by zero prevention
  - Invalid operation warnings
  - Clear error messages

## 🖼️ Screenshots

The calculator features:
- **Dark Theme**: Modern #2c2c2c background
- **Color-Coded Buttons**: 
  - Blue (#4CAF50) for numbers
  - Orange (#FF9800) for operations
  - Red (#f44336) for clear/delete
- **Large Display**: Easy-to-read results
- **Grid Layout**: Organized button placement

## 🚀 Installation

### Prerequisites
- Python 3.8 or higher
- Tkinter (usually comes with Python)

### Setup

1. **Clone the repository**
```bash
git clone https://github.com/umair-aziz025/tkinter-calculator-app.git
cd tkinter-calculator-app
```

2. **Verify Tkinter installation**
```bash
python -m tkinter
```
This should open a small Tk window. If not, install Tkinter:

**Ubuntu/Debian:**
```bash
sudo apt-get install python3-tk
```

**Fedora:**
```bash
sudo dnf install python3-tkinter
```

**macOS:**
Tkinter comes pre-installed with Python

**Windows:**
Tkinter comes pre-installed with Python

3. **Run the calculator**
```bash
python calculator.py
```

## 📖 Usage

### Basic Calculations

1. Launch the application
2. Click number buttons or use keyboard
3. Click operation button (+, -, *, /)
4. Enter second number
5. Press = (or Enter) to see result

### Scientific Functions

- **Square Root (√)**: Click √ button or type 's'
- **Square (x²)**: Click x² button or type '^'
- **Percentage (%)**: Click % button or type '%'
- **Sign Change (+/-)**: Click ± button to toggle sign

### Examples

**Basic Math:**
```
5 + 3 = 8
10 - 4 = 6
7 * 6 = 42
20 / 4 = 5
```

**Scientific:**
```
√16 = 4
5² = 25
50% = 0.5
-5 (±) = 5
```

## ⌨️ Keyboard Shortcuts

| Key | Function |
|-----|----------|
| 0-9 | Number input |
| + | Addition |
| - | Subtraction |
| * | Multiplication |
| / | Division |
| . | Decimal point |
| Enter/Return | Equals (=) |
| Backspace | Clear (C) |
| Delete | All Clear (AC) |
| Escape | Close calculator |
| s | Square root |
| ^ | Square |
| % | Percentage |

## 📁 Project Structure

```
tkinter-calculator-app/
├── calculator.py            # Main application file
├── README.md               # This file
└── requirements.txt        # (Optional) Python dependencies
```

## 🛠️ Technologies Used

- **Language**: Python 3.8+
- **GUI Framework**: Tkinter (built-in)
- **Math Operations**: Python math module
- **Layout**: Grid geometry manager

## 💻 Code Structure

### Calculator Class
```python
class Calculator:
    def __init__(self, root):
        self.root = root
        self.root.title("Calculator")
        self.current = "0"
        self.previous = ""
        self.operator = ""
        
    def create_display(self):
        # Display creation logic
        
    def create_buttons(self):
        # Button layout and configuration
        
    def button_click(self, value):
        # Handle button clicks
        
    def calculate(self):
        # Perform calculations
```

### Button Configuration
```python
# Numbers - Green background
# Operations - Orange background  
# Functions - Blue background
# Clear/Delete - Red background
```

## 🎨 Customization

### Changing Colors

Edit the button creation section in `calculator.py`:

```python
# Number buttons
bg_color = '#4CAF50'  # Green
fg_color = 'white'

# Operation buttons
bg_color = '#FF9800'  # Orange

# Function buttons
bg_color = '#2196F3'  # Blue

# Clear button
bg_color = '#f44336'  # Red
```

### Changing Size

Modify in `__init__` method:
```python
self.root.geometry("400x500")  # Width x Height
```

### Adding New Functions

Example - Adding cube function:
```python
def cube(self):
    try:
        num = float(self.current)
        self.current = str(num ** 3)
        self.display.delete(0, tk.END)
        self.display.insert(0, self.current)
    except:
        self.current = "Error"
```

## 🚀 Advanced Features Ideas

### Future Enhancements
- [ ] Scientific calculator mode with trigonometric functions
- [ ] Calculation history
- [ ] Memory functions (M+, M-, MR, MC)
- [ ] Programmable mode (hex, bin, oct)
- [ ] Unit conversions
- [ ] Graph plotting
- [ ] Export results to file
- [ ] Theme customization

### Extended Scientific Features
```python
# Trigonometric functions
sin, cos, tan, asin, acos, atan

# Logarithmic functions  
log, ln, log10

# Advanced operations
factorial, power, root
```

## 🐛 Troubleshooting

### Tkinter Not Found
```bash
# Install Tkinter
sudo apt-get install python3-tk  # Ubuntu/Debian
```

### Display Not Updating
- Check event binding
- Verify display.delete() and display.insert() calls
- Ensure proper widget references

### Buttons Not Responding
- Check button command callbacks
- Verify grid layout configuration
- Check for syntax errors in event handlers

## 🧪 Testing

### Manual Testing Checklist
- [ ] Basic arithmetic operations
- [ ] Division by zero handling
- [ ] Decimal point functionality
- [ ] Clear and all-clear functions
- [ ] Scientific functions
- [ ] Keyboard input
- [ ] Display overflow handling

## 📦 Creating Executable

### Using PyInstaller

1. Install PyInstaller:
```bash
pip install pyinstaller
```

2. Create executable:
```bash
pyinstaller --onefile --windowed calculator.py
```

3. Find executable in `dist/` folder

## 📝 License

This project is open source and available under the MIT License.

## 👤 Author

**Umair Aziz**
- GitHub: [@umair-aziz025](https://github.com/umair-aziz025)

## 🤝 Contributing

Contributions, issues, and feature requests are welcome!

### How to Contribute
1. Fork the repository
2. Create a feature branch
3. Commit your changes
4. Push to the branch
5. Open a Pull Request

## ⭐ Show your support

Give a ⭐️ if this project helped you!

## 📚 Learning Resources

- [Tkinter Documentation](https://docs.python.org/3/library/tkinter.html)
- [Python GUI Programming](https://realpython.com/python-gui-tkinter/)
- [Math Module Docs](https://docs.python.org/3/library/math.html)

---

**Built with Python & Tkinter 🐍**