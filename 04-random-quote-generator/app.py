from flask import Flask, render_template
import random

app = Flask(__name__)

QUOTES = [
    ("The best way to get started is to quit talking and begin doing.", "Walt Disney"),
    ("Success is not the key to happiness. Happiness is the key to success.", "Albert Schweitzer"),
    ("Don’t let yesterday take up too much of today.", "Will Rogers"),
    ("It’s not whether you get knocked down, it’s whether you get up.", "Vince Lombardi"),
    ("If you are working on something exciting, it will keep you motivated.", "Steve Jobs"),
    ("The harder you work for something, the greater you’ll feel when you achieve it.", "Unknown"),
    ("Dream bigger. Do bigger.", "Unknown"),
    ("Don’t watch the clock; do what it does. Keep going.", "Sam Levenson"),
    ("Great things never come from comfort zones.", "Unknown"),
    ("Push yourself, because no one else is going to do it for you.", "Unknown")
]


@app.route('/')
def home():
    quote, author = random.choice(QUOTES)
    return render_template('quote.html', quote=quote, author=author)

# AJAX endpoint for random quote
from flask import jsonify
@app.route('/random-quote')
def random_quote():
    quote, author = random.choice(QUOTES)
    return jsonify({'quote': quote, 'author': author})

if __name__ == '__main__':
    app.run(debug=True)
