# Twitter Bot Automation Dashboard

![Python](https://img.shields.io/badge/Python-3.8+-blue)
![Flask](https://img.shields.io/badge/Flask-2.0+-green)
![Status](https://img.shields.io/badge/Status-Active-success)

A powerful Flask-based web dashboard for automating Twitter/X bot activities including liking, retweeting, and engagement tracking with real-time monitoring.

## 📋 Table of Contents
- [Features](#features)
- [Screenshots](#screenshots)
- [Installation](#installation)
- [Configuration](#configuration)
- [Usage](#usage)
- [Project Structure](#project-structure)
- [Technologies Used](#technologies-used)

## ✨ Features

### Core Functionality
- 🤖 **Automated Bot Actions**
  - Auto-like tweets from target accounts
  - Auto-retweet functionality
  - Configurable action delays
  - Batch processing

- 📊 **Real-Time Dashboard**
  - Live bot status monitoring
  - Action statistics tracking
  - Success/error rate visualization
  - Activity timeline

- ⚙️ **Configuration Management**
  - Web-based configuration editor
  - Target username management
  - Delay settings (min/max)
  - Enable/disable specific actions

- 📝 **Logging System**
  - Detailed activity logs
  - Error tracking
  - Performance metrics
  - Searchable log viewer

### Advanced Features
- 🔄 **Demo Mode**: Test functionality without actual API calls
- 🛡️ **Rate Limiting**: Smart delays to avoid API restrictions
- 📈 **Statistics**: Comprehensive action tracking
- 🎯 **Batch Processing**: Efficient multi-account handling

## 🚀 Installation

### Prerequisites
- Python 3.8 or higher
- pip (Python package manager)
- Twitter/X API credentials (API Key, API Secret, Access Token, Access Token Secret)

### Setup

1. **Clone the repository**
```bash
git clone https://github.com/umair-aziz025/twitter-bot-dashboard.git
cd twitter-bot-dashboard
```

2. **Create virtual environment (Optional but recommended)**
```bash
python -m venv venv
# Windows
venv\Scripts\activate
# Linux/Mac
source venv/bin/activate
```

3. **Install dependencies**
```bash
pip install flask tweepy python-dotenv
```

4. **Configure Twitter API credentials**

Create a `.env` file in the project root:
```env
TWITTER_API_KEY=your_api_key_here
TWITTER_API_SECRET=your_api_secret_here
TWITTER_ACCESS_TOKEN=your_access_token_here
TWITTER_ACCESS_TOKEN_SECRET=your_access_token_secret_here
```

5. **Run the application**
```bash
python twitter_bot_app.py
```

6. **Access the dashboard**
Open your browser and navigate to: `http://localhost:5000`

## ⚙️ Configuration

### Target Usernames
Edit the `config.json` file or use the web interface to set target accounts:
```json
{
  "target_usernames": ["account1", "account2", "account3"],
  "action_delay_min": 5,
  "action_delay_max": 15,
  "batch_delay_min": 10,
  "batch_delay_max": 10,
  "max_results_per_batch": 10,
  "enable_likes": true,
  "enable_retweets": true
}
```

### Configuration Options

| Option | Description | Default |
|--------|-------------|---------|
| `target_usernames` | List of Twitter accounts to monitor | [] |
| `action_delay_min` | Minimum delay between actions (seconds) | 5 |
| `action_delay_max` | Maximum delay between actions (seconds) | 15 |
| `batch_delay_min` | Minimum delay between batches (minutes) | 10 |
| `batch_delay_max` | Maximum delay between batches (minutes) | 10 |
| `max_results_per_batch` | Tweets to process per batch | 10 |
| `enable_likes` | Enable auto-liking | true |
| `enable_retweets` | Enable auto-retweeting | true |

## 📖 Usage

### Starting the Bot

1. Access the dashboard at `http://localhost:5000`
2. Configure your target usernames in the "Configuration" tab
3. Click "Start Bot" to begin automation
4. Monitor real-time activity in the dashboard

### Stopping the Bot

- Click the "Stop Bot" button in the dashboard
- Or use Ctrl+C in the terminal

### Viewing Logs

- Navigate to the "Logs" tab in the dashboard
- View detailed activity history
- Filter by date, action type, or status

### Demo Mode

To test without making actual API calls:
```bash
python demo_mode.py
```

## 📁 Project Structure

```
twitter-bot-dashboard/
├── twitter_bot_app.py       # Main Flask application
├── automate.py              # Bot automation logic
├── logger_config.py         # Logging configuration
├── demo_mode.py             # Demo/testing mode
├── config.json              # Configuration file
├── .env                     # API credentials (create this)
├── templates/               # HTML templates
│   ├── dashboard.html       # Main dashboard
│   ├── config.html          # Configuration page
│   └── logs.html            # Logs viewer
├── static/                  # Static assets
│   └── css/
│       └── styles.css       # Custom styles
└── README.md               # This file
```

## 🛠️ Technologies Used

- **Backend**: Flask (Python web framework)
- **API**: Tweepy (Twitter API wrapper)
- **Frontend**: HTML5, CSS3, JavaScript
- **Logging**: Python logging module
- **Environment**: python-dotenv

## 🔒 Security Best Practices

1. **Never commit `.env` file** to version control
2. **Use environment variables** for sensitive data
3. **Implement rate limiting** to avoid Twitter API restrictions
4. **Regularly rotate** API credentials
5. **Monitor bot activity** for unusual patterns

## ⚠️ Important Notes

- **Twitter API Limits**: Be aware of Twitter's rate limits
- **Terms of Service**: Ensure compliance with Twitter's automation rules
- **Ethical Use**: Use responsibly and respect Twitter's policies
- **Rate Limiting**: Built-in delays help avoid detection/suspension

## 🐛 Troubleshooting

### Bot not starting
- Check `.env` file for correct API credentials
- Ensure Twitter API keys are valid
- Check internet connection

### Actions not working
- Verify target usernames exist
- Check Twitter API rate limits
- Review logs for error messages

### Dashboard not accessible
- Ensure port 5000 is not in use
- Check firewall settings
- Verify Flask is running correctly

## 📝 License

This project is for educational purposes only. Use responsibly and in accordance with Twitter's Terms of Service.

## 👤 Author

**Umair Aziz**
- GitHub: [@umair-aziz025](https://github.com/umair-aziz025)

## 🤝 Contributing

Contributions, issues, and feature requests are welcome!

## ⭐ Show your support

Give a ⭐️ if this project helped you!

---

**Disclaimer**: This tool is for educational purposes. Automated activity on Twitter may violate their Terms of Service. Use at your own risk.