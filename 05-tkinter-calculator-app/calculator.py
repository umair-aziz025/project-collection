import tkinter as tk
from tkinter import messagebox
import math

class Calculator:
    def __init__(self, root):
        self.root = root
        self.root.title("Calculator")
        self.root.geometry("400x500")
        self.root.resizable(False, False)
        self.root.configure(bg='#2c2c2c')
        
        # Variables
        self.current = "0"
        self.previous = ""
        self.operator = ""
        self.total = 0
        
        # Create display
        self.create_display()
        
        # Create buttons
        self.create_buttons()
    
    def create_display(self):
        # Display frame
        display_frame = tk.Frame(self.root, bg='#2c2c2c')
        display_frame.pack(pady=20, padx=20, fill='x')
        
        # Display entry
        self.display = tk.Entry(
            display_frame,
            font=('Arial', 24, 'bold'),
            justify='right',
            bd=0,
            bg='#1a1a1a',
            fg='white',
            insertbackground='white'
        )
        self.display.pack(fill='x', ipady=10)
        self.display.insert(0, "0")
        self.display.configure(state='readonly')
    
    def create_buttons(self):
        # Button frame
        button_frame = tk.Frame(self.root, bg='#2c2c2c')
        button_frame.pack(fill='both', expand=True, padx=20, pady=(0, 20))
        
        # Button configuration
        button_config = {
            'font': ('Arial', 16, 'bold'),
            'width': 5,
            'height': 2,
            'bd': 0,
            'relief': 'flat'
        }
        
        # Number buttons style
        num_style = {**button_config, 'bg': '#404040', 'fg': 'white', 'activebackground': '#505050'}
        
        # Operator buttons style
        op_style = {**button_config, 'bg': '#ff9500', 'fg': 'white', 'activebackground': '#ffad33'}
        
        # Special buttons style
        special_style = {**button_config, 'bg': '#666666', 'fg': 'white', 'activebackground': '#777777'}
        
        # Button layout
        buttons = [
            ('C', 0, 0, special_style, self.clear),
            ('±', 0, 1, special_style, self.plus_minus),
            ('%', 0, 2, special_style, self.percentage),
            ('÷', 0, 3, op_style, lambda: self.operation('÷')),
            
            ('7', 1, 0, num_style, lambda: self.number_press('7')),
            ('8', 1, 1, num_style, lambda: self.number_press('8')),
            ('9', 1, 2, num_style, lambda: self.number_press('9')),
            ('×', 1, 3, op_style, lambda: self.operation('×')),
            
            ('4', 2, 0, num_style, lambda: self.number_press('4')),
            ('5', 2, 1, num_style, lambda: self.number_press('5')),
            ('6', 2, 2, num_style, lambda: self.number_press('6')),
            ('-', 2, 3, op_style, lambda: self.operation('-')),
            
            ('1', 3, 0, num_style, lambda: self.number_press('1')),
            ('2', 3, 1, num_style, lambda: self.number_press('2')),
            ('3', 3, 2, num_style, lambda: self.number_press('3')),
            ('+', 3, 3, op_style, lambda: self.operation('+')),
            
            ('0', 4, 0, {**num_style, 'width': 11}, lambda: self.number_press('0')),
            ('.', 4, 2, num_style, self.decimal),
            ('=', 4, 3, op_style, self.calculate)
        ]
        
        # Create buttons
        for (text, row, col, style, command) in buttons:
            if text == '0':  # Special case for 0 button (spans 2 columns)
                btn = tk.Button(button_frame, text=text, command=command, **style)
                btn.grid(row=row, column=col, columnspan=2, padx=2, pady=2, sticky='ew')
            else:
                btn = tk.Button(button_frame, text=text, command=command, **style)
                btn.grid(row=row, column=col, padx=2, pady=2, sticky='ew')
        
        # Configure grid weights
        for i in range(4):
            button_frame.grid_columnconfigure(i, weight=1)
        for i in range(5):
            button_frame.grid_rowconfigure(i, weight=1)
    
    def update_display(self, value):
        self.display.configure(state='normal')
        self.display.delete(0, tk.END)
        self.display.insert(0, str(value))
        self.display.configure(state='readonly')
    
    def number_press(self, num):
        if self.current == "0":
            self.current = num
        else:
            self.current += num
        self.update_display(self.current)
    
    def decimal(self):
        if "." not in self.current:
            self.current += "."
            self.update_display(self.current)
    
    def clear(self):
        self.current = "0"
        self.previous = ""
        self.operator = ""
        self.total = 0
        self.update_display("0")
    
    def plus_minus(self):
        if self.current != "0":
            if self.current.startswith("-"):
                self.current = self.current[1:]
            else:
                self.current = "-" + self.current
            self.update_display(self.current)
    
    def percentage(self):
        try:
            result = float(self.current) / 100
            self.current = str(result)
            self.update_display(self.current)
        except ValueError:
            messagebox.showerror("Error", "Invalid input")
    
    def operation(self, op):
        if self.operator and self.previous:
            self.calculate()
        
        self.previous = self.current
        self.current = "0"
        self.operator = op
    
    def calculate(self):
        if self.operator and self.previous:
            try:
                prev_val = float(self.previous)
                curr_val = float(self.current)
                
                if self.operator == '+':
                    result = prev_val + curr_val
                elif self.operator == '-':
                    result = prev_val - curr_val
                elif self.operator == '×':
                    result = prev_val * curr_val
                elif self.operator == '÷':
                    if curr_val == 0:
                        messagebox.showerror("Error", "Cannot divide by zero")
                        return
                    result = prev_val / curr_val
                
                # Format result
                if result.is_integer():
                    result = int(result)
                else:
                    result = round(result, 10)  # Avoid floating point precision issues
                
                self.current = str(result)
                self.update_display(self.current)
                
                # Reset for next calculation
                self.previous = ""
                self.operator = ""
                
            except ValueError:
                messagebox.showerror("Error", "Invalid calculation")
            except Exception as e:
                messagebox.showerror("Error", f"An error occurred: {str(e)}")

def main():
    root = tk.Tk()
    calculator = Calculator(root)
    root.mainloop()

if __name__ == "__main__":
    main()