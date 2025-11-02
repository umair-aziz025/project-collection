from flask import Flask, render_template, request, jsonify, redirect, url_for, flash
import threading
from datetime import datetime
import json
import os
import glob
from automate import (
    run_automation_bot, 
    stop_bot, 
    get_bot_status,
    bot_stats,
    load_config
)

app = Flask(__name__)
app.secret_key = 'your-secret-key-here'  # Change this to a random secret key

# Default automation configuration
automation_config = {
    'target_usernames': ['urduwalanews', 'paktweets', 'urdunews24', 'dailyurdu'],
    'action_delay_min': 5,
    'action_delay_max': 15,
    'batch_delay_min': 10,
    'batch_delay_max': 10,
    'max_results_per_batch': 10,
    'enable_likes': True,
    'enable_retweets': True
}

# Bot management variables
bot_thread = None
bot_running = False

@app.route('/')
def dashboard():
    """Main dashboard page."""
    status = get_bot_status()
    return render_template('dashboard.html', 
                         status=status, 
                         stats=bot_stats, 
                         config=automation_config)

@app.route('/start')
def start_bot():
    """Start the automation bot."""
    global bot_thread, bot_running
    
    if not bot_running:
        bot_thread = threading.Thread(target=run_automation_bot, daemon=True)
        bot_thread.start()
        bot_running = True
        flash('Bot started successfully!', 'success')
    else:
        flash('Bot is already running!', 'warning')
    
    return redirect(url_for('dashboard'))

@app.route('/stop')
def stop_bot_route():
    """Stop the automation bot."""
    global bot_running
    
    if bot_running:
        stop_bot()
        bot_running = False
        flash('Bot stopped successfully!', 'success')
    else:
        flash('Bot is not running!', 'warning')
    
    return redirect(url_for('dashboard'))

@app.route('/status')
def bot_status():
    """Get bot status as JSON."""
    return jsonify({
        'running': bot_running,
        'status': get_bot_status(),
        'stats': bot_stats
    })

@app.route('/api/start', methods=['POST'])
def api_start_bot():
    """API endpoint to start the automation bot."""
    global bot_thread, bot_running
    
    try:
        if not bot_running:
            # Get configuration from request if provided
            data = request.get_json() if request.is_json else {}
            
            # Update automation config with provided settings
            if data:
                if 'target_usernames' in data:
                    automation_config['target_usernames'] = data['target_usernames']
                if 'enable_likes' in data:
                    automation_config['enable_likes'] = data['enable_likes']
                if 'enable_retweets' in data:
                    automation_config['enable_retweets'] = data['enable_retweets']
            
            # Check if demo mode is requested
            demo_mode = data.get('demo_mode', False) if data else False
            
            if demo_mode:
                # Start demo mode
                from demo_mode import run_demo_automation
                bot_thread = threading.Thread(target=run_demo_automation, daemon=True)
                bot_thread.start()
                bot_running = True
                
                return jsonify({
                    'success': True, 
                    'message': 'Bot started in DEMO mode (simulated tweets)!',
                    'config': automation_config,
                    'demo_mode': True
                })
            else:
                # Start bot with current config
                bot_thread = threading.Thread(
                    target=run_automation_bot, 
                    args=(
                        automation_config.get('target_usernames'),
                        automation_config.get('enable_likes', True),
                        automation_config.get('enable_retweets', True)
                    ),
                    daemon=True
                )
                bot_thread.start()
                bot_running = True
                
                return jsonify({
                    'success': True, 
                    'message': 'Bot started successfully!',
                    'config': automation_config
                })
        else:
            return jsonify({
                'success': False, 
                'error': 'Bot is already running!'
            })
    except Exception as e:
        return jsonify({
            'success': False, 
            'error': f'Error starting bot: {str(e)}'
        })

@app.route('/api/stop', methods=['POST'])
def api_stop_bot():
    """API endpoint to stop the automation bot."""
    global bot_running
    
    try:
        if bot_running:
            stop_bot()
            bot_running = False
            return jsonify({
                'success': True, 
                'message': 'Bot stopped successfully!'
            })
        else:
            return jsonify({
                'success': False, 
                'error': 'Bot is not running!'
            })
    except Exception as e:
        return jsonify({
            'success': False, 
            'error': f'Error stopping bot: {str(e)}'
        })

@app.route('/api/status')
def api_bot_status():
    """API endpoint to get bot status."""
    status = get_bot_status()
    return jsonify({
        'running': status['running'],
        'stats': status['stats']
    })

@app.route('/config')
def config_page():
    """Configuration page."""
    # Load fresh config from file
    current_config = load_config()
    if not current_config:
        current_config = {
            'twitter_api': {
                'api_key': '',
                'api_key_secret': '',
                'access_token': '',
                'access_token_secret': ''
            },
            'automation_settings': automation_config,
            'proxy_settings': {
                'use_paid_proxy': False,
                'paid_proxy_url': 'http://user:password@host:port',
                'max_proxy_tests': 20,
                'proxy_timeout': 10
            },
            'web_app': {
                'host': '0.0.0.0',
                'port': 5000,
                'debug': True
            }
        }
    return render_template('config.html', config=current_config)

@app.route('/logs')
def logs_page():
    """Logs page."""
    return render_template('logs.html')

@app.route('/api/config')
def api_get_config():
    """Get current configuration."""
    current_config = load_config()
    if current_config:
        return jsonify(current_config['automation_settings'])
    else:
        return jsonify(automation_config)

@app.route('/api/config', methods=['POST'])
def api_save_config():
    """Save configuration to config.json file."""
    try:
        data = request.get_json()
        
        # Save to config.json
        config_path = os.path.join(os.path.dirname(__file__), 'config.json')
        
        with open(config_path, 'w') as f:
            json.dump(data, f, indent=2)
        
        # Update automation config
        if 'automation_settings' in data:
            automation_config.update(data['automation_settings'])
        
        return jsonify({'success': True, 'message': 'Configuration saved successfully'})
    except Exception as e:
        return jsonify({'success': False, 'error': str(e)})

@app.route('/api/config/reset', methods=['POST'])
def api_reset_config():
    """Reset configuration to defaults."""
    try:
        default_config = {
            'twitter_api': {
                'api_key': '',
                'api_key_secret': '',
                'access_token': '',
                'access_token_secret': ''
            },
            'automation_settings': {
                'target_usernames': ['urduwalanews', 'paktweets', 'urdunews24', 'dailyurdu'],
                'action_delay_min': 5,
                'action_delay_max': 15,
                'batch_delay_min': 10,
                'batch_delay_max': 10,
                'max_results_per_batch': 10,
                'enable_likes': True,
                'enable_retweets': True
            },
            'proxy_settings': {
                'use_paid_proxy': False,
                'paid_proxy_url': 'http://user:password@host:port',
                'max_proxy_tests': 20,
                'proxy_timeout': 10
            },
            'web_app': {
                'host': '0.0.0.0',
                'port': 5000,
                'debug': True
            }
        }
        
        config_path = os.path.join(os.path.dirname(__file__), 'config.json')
        with open(config_path, 'w') as f:
            json.dump(default_config, f, indent=2)
        
        automation_config.update(default_config['automation_settings'])
        
        return jsonify({'success': True, 'message': 'Configuration reset to defaults'})
    except Exception as e:
        return jsonify({'success': False, 'error': str(e)})

@app.route('/api/test-connection', methods=['POST'])
def api_test_connection():
    """Test Twitter API connection."""
    try:
        from automate import get_tweepy_client
        client = get_tweepy_client()
        
        if client:
            # Test authentication by getting user info
            me = client.get_me()
            return jsonify({
                'success': True, 
                'message': 'Connection successful',
                'username': me.data.username
            })
        else:
            return jsonify({
                'success': False, 
                'error': 'Failed to authenticate with Twitter API'
            })
    except Exception as e:
        return jsonify({'success': False, 'error': str(e)})

@app.route('/api/logs')
def api_get_logs():
    """Get recent log entries."""
    try:
        logs = []
        log_dir = os.path.join(os.path.dirname(__file__), 'logs')
        
        if os.path.exists(log_dir):
            # Get the most recent log file
            log_files = glob.glob(os.path.join(log_dir, 'twitter_automation_*.log'))
            if log_files:
                latest_log = max(log_files, key=os.path.getctime)
                
                with open(latest_log, 'r') as f:
                    lines = f.readlines()
                    
                # Parse last 100 lines
                for line in lines[-100:]:
                    line = line.strip()
                    if line:
                        # Simple log parsing
                        parts = line.split(' - ', 3)
                        if len(parts) >= 4:
                            timestamp = parts[0]
                            level = parts[2].lower()
                            message = parts[3]
                            
                            logs.append({
                                'timestamp': timestamp,
                                'level': level,
                                'message': message
                            })
        
        return jsonify({'logs': logs})
    except Exception as e:
        return jsonify({'logs': [], 'error': str(e)})

@app.route('/api/logs/<filename>')
def api_log_content(filename):
    """API endpoint to get content of a specific log file."""
    try:
        logs_dir = os.path.join(os.path.dirname(__file__), 'logs')
        log_path = os.path.join(logs_dir, filename)
        
        if not os.path.exists(log_path):
            return jsonify({'error': 'Log file not found'})
        
        with open(log_path, 'r', encoding='utf-8') as f:
            lines = f.readlines()
            # Get last 100 lines
            recent_lines = lines[-100:] if len(lines) > 100 else lines
        
        return jsonify({'content': ''.join(recent_lines), 'total_lines': len(lines)})
    except Exception as e:
        return jsonify({'error': str(e)})

if __name__ == '__main__':
    app.run(debug=True, host='0.0.0.0', port=5000)
