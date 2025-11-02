# My Python Projects Portfolio

Welcome to my collection of Python projects! Each project is organized in its own directory with complete documentation and is ready to be pushed to GitHub.

## 📁 Projects Overview

### 1. E-Commerce Database Schema
**Directory:** `01-ecommerce-database-schema/`
**Description:** A comprehensive, normalized database schema for an e-commerce platform with 12 entities (Users, Products, Orders, etc.) designed to 3NF standards.

**Tech Stack:**
- SQLite / MySQL
- Database Design
- SQL

**Status:** ✅ Tested and Working

**Repository:** `ecommerce-database-schema`

---

### 2. Twitter Bot Dashboard
**Directory:** `02-twitter-bot-dashboard/`
**Description:** A Flask-based web dashboard for automating Twitter/X bot activities including liking, retweeting, and engagement tracking.

**Tech Stack:**
- Python (Flask)
- Tweepy (Twitter API)
- HTML/CSS/JavaScript

**Status:** ✅ Tested and Working

**Repository:** `twitter-bot-dashboard`

---

### 3. Flask Calculator Web App
**Directory:** `03-flask-calculator-app/`
**Description:** A simple yet elegant web-based calculator supporting basic arithmetic operations with error handling.

**Tech Stack:**
- Python (Flask)
- HTML/CSS
- Jinja2 Templates

**Status:** ✅ Tested and Working

**Repository:** `flask-calculator-app`

---

### 4. Random Quote Generator
**Directory:** `04-random-quote-generator/`
**Description:** A Flask web application that displays random motivational quotes with AJAX support for instant refresh.

**Tech Stack:**
- Python (Flask)
- HTML/CSS/JavaScript
- JSON API

**Status:** ✅ Tested and Working

**Repository:** `random-quote-generator`

---

### 5. Tkinter Calculator Desktop App
**Directory:** `05-tkinter-calculator-app/`
**Description:** A feature-rich desktop calculator with a modern dark theme, supporting basic and scientific operations.

**Tech Stack:**
- Python (Tkinter)
- GUI Programming
- Math Module

**Status:** ✅ Tested and Working

**Repository:** `tkinter-calculator-app`

---

## 🚀 Quick Start Guide for Each Project

### Testing Projects Locally

**Database Schema:**
```bash
cd 01-ecommerce-database-schema
sqlite3 ecommerce.db < create_tables_sqlite.sql
sqlite3 ecommerce.db < sample_data_sqlite.sql
```

**Flask Projects (Calculator, Quote Generator, Twitter Bot):**
```bash
cd [project-directory]
pip install flask
python app.py
# Open http://localhost:5000
```

**Tkinter Calculator:**
```bash
cd 05-tkinter-calculator-app
python calculator.py
```

---

## 📤 Pushing to GitHub

### Method 1: Using GitHub CLI (Recommended)

For each project, run these commands:

```bash
# Navigate to project directory
cd 01-ecommerce-database-schema

# Initialize git repository
git init

# Add all files
git add .

# Commit
git commit -m "Initial commit: E-Commerce Database Schema"

# Create GitHub repository and push
gh repo create ecommerce-database-schema --public --source=. --push
```

Repeat for other projects:
- `02-twitter-bot-dashboard` → `twitter-bot-dashboard`
- `03-flask-calculator-app` → `flask-calculator-app`
- `04-random-quote-generator` → `random-quote-generator`
- `05-tkinter-calculator-app` → `tkinter-calculator-app`

### Method 2: Using GitHub Web Interface

1. Go to https://github.com/umair-aziz025
2. Click "New repository"
3. Create repository (e.g., `ecommerce-database-schema`)
4. Don't initialize with README
5. Run these commands in project directory:

```bash
cd 01-ecommerce-database-schema
git init
git add .
git commit -m "Initial commit: E-Commerce Database Schema"
git branch -M main
git remote add origin https://github.com/umair-aziz025/ecommerce-database-schema.git
git push -u origin main
```

### Method 3: Using Git Bash / PowerShell

**Complete Script for All Projects:**

```powershell
# Set your GitHub username
$githubUser = "umair-aziz025"

# Project 1: Database Schema
cd "C:\Users\stxrdust\Desktop\hhhh\01-ecommerce-database-schema"
git init
git add .
git commit -m "Initial commit: E-Commerce Database Schema with 12 normalized tables"
git branch -M main
git remote add origin "https://github.com/$githubUser/ecommerce-database-schema.git"
git push -u origin main

# Project 2: Twitter Bot
cd "C:\Users\stxrdust\Desktop\hhhh\02-twitter-bot-dashboard"
git init
git add .
git commit -m "Initial commit: Twitter Bot Dashboard with Flask"
git branch -M main
git remote add origin "https://github.com/$githubUser/twitter-bot-dashboard.git"
git push -u origin main

# Project 3: Flask Calculator
cd "C:\Users\stxrdust\Desktop\hhhh\03-flask-calculator-app"
git init
git add .
git commit -m "Initial commit: Flask Calculator Web Application"
git branch -M main
git remote add origin "https://github.com/$githubUser/flask-calculator-app.git"
git push -u origin main

# Project 4: Quote Generator
cd "C:\Users\stxrdust\Desktop\hhhh\04-random-quote-generator"
git init
git add .
git commit -m "Initial commit: Random Quote Generator with Flask"
git branch -M main
git remote add origin "https://github.com/$githubUser/random-quote-generator.git"
git push -u origin main

# Project 5: Tkinter Calculator
cd "C:\Users\stxrdust\Desktop\hhhh\05-tkinter-calculator-app"
git init
git add .
git commit -m "Initial commit: Tkinter Desktop Calculator Application"
git branch -M main
git remote add origin "https://github.com/$githubUser/tkinter-calculator-app.git"
git push -u origin main
```

---

## 📋 Pre-Push Checklist

For each project, verify:
- [ ] README.md is complete and informative
- [ ] .gitignore file is present
- [ ] No sensitive data (API keys, passwords) in code
- [ ] Code is tested and working
- [ ] Dependencies are documented
- [ ] Screenshots/examples (if applicable)

---

## 🔑 Environment Variables (For Twitter Bot)

Before pushing the Twitter Bot, make sure to:

1. Create `.env.example` file with placeholders:
```env
TWITTER_API_KEY=your_api_key_here
TWITTER_API_SECRET=your_api_secret_here
TWITTER_ACCESS_TOKEN=your_access_token_here
TWITTER_ACCESS_TOKEN_SECRET=your_access_token_secret_here
```

2. Ensure `.env` is in `.gitignore` (already done)

3. Never commit actual credentials

---

## 📊 Repository Setup Tips

### Good Commit Messages
- "Initial commit: [Project Name]"
- "Add: [Feature description]"
- "Fix: [Bug description]"
- "Update: [What was updated]"
- "Docs: [Documentation changes]"

### Repository Topics (Add on GitHub)
- For Database: `database`, `sql`, `sqlite`, `schema-design`, `normalization`
- For Flask apps: `flask`, `python`, `web-app`, `html-css`
- For Tkinter: `tkinter`, `gui`, `desktop-app`, `calculator`

### License
Consider adding MIT License to each repository for open source sharing.

---

## 🎯 Next Steps

1. ✅ All projects organized and tested
2. ✅ Documentation created
3. ⏳ Create GitHub repositories (use script above)
4. ⏳ Push each project
5. ⏳ Add topics and descriptions on GitHub
6. ⏳ Update your GitHub profile README with links

---

## 📝 Sample GitHub Profile README

Add this to your main profile README:

```markdown
## 🚀 Featured Projects

### 💾 [E-Commerce Database Schema](https://github.com/umair-aziz025/ecommerce-database-schema)
Normalized database design with 12 entities for e-commerce platform (3NF)

### 🤖 [Twitter Bot Dashboard](https://github.com/umair-aziz025/twitter-bot-dashboard)
Flask-based automation dashboard for Twitter/X engagement

### 🧮 [Flask Calculator](https://github.com/umair-aziz025/flask-calculator-app)
Web-based calculator with clean UI and error handling

### 💭 [Quote Generator](https://github.com/umair-aziz025/random-quote-generator)
Random motivational quotes with AJAX support

### 🖥️ [Tkinter Calculator](https://github.com/umair-aziz025/tkinter-calculator-app)
Desktop calculator with modern dark theme
```

---

## 🔗 Useful Links

- **Your GitHub:** https://github.com/umair-aziz025
- **Git Documentation:** https://git-scm.com/doc
- **GitHub Guides:** https://guides.github.com/

---

**Created:** November 2025  
**Author:** Umair Aziz  
**Total Projects:** 5

Happy Coding! 🎉