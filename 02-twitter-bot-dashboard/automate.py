import tweepy
import time
import requests
import random
from itertools import cycle
import os
import threading
from datetime import datetime
import json
from logger_config import setup_logging, log_action, log_proxy_test, log_session_start, log_session_end

# Initialize logging
logger = setup_logging()

def load_config():
    """Load configuration from config.json file."""
    config_path = os.path.join(os.path.dirname(__file__), 'config.json')
    try:
        with open(config_path, 'r') as f:
            return json.load(f)
    except FileNotFoundError:
        logger.error("config.json not found. Using default values.")
        return None
    except json.JSONDecodeError:
        logger.error("Invalid JSON in config.json. Using default values.")
        return None

# Load configuration
config = load_config()

# API Configuration
if config:
    API_KEY = config['twitter_api']['api_key']
    API_KEY_SECRET = config['twitter_api']['api_key_secret']
    ACCESS_TOKEN = config['twitter_api']['access_token']
    ACCESS_TOKEN_SECRET = config['twitter_api']['access_token_secret']
    
    # Automation settings
    TARGET_USERNAMES = config['automation_settings'].get('target_usernames', ['urduwalanews', 'paktweets'])
    ACTION_DELAY_MIN = config['automation_settings']['action_delay_min']
    ACTION_DELAY_MAX = config['automation_settings']['action_delay_max']
    BATCH_DELAY_MIN = config['automation_settings']['batch_delay_min']
    BATCH_DELAY_MAX = config['automation_settings']['batch_delay_max']
    MAX_RESULTS_PER_BATCH = config['automation_settings']['max_results_per_batch']
    
    # Proxy settings
    USE_PAID_PROXY = config['proxy_settings']['use_paid_proxy']
    PAID_PROXY_URL = config['proxy_settings']['paid_proxy_url']
else:
    # Fallback to hardcoded values
    API_KEY = "S1GUzEvFRIUKe9y8JWASbJX5f"
    API_KEY_SECRET = "bzzjTzudct5uNYmlF77wPGWH5EDELj2JRGLIrWLVyxk8J3c14q"
    ACCESS_TOKEN = "1938975303617159168-0z0AG8aFs6fvGJTNZi1320BLiYiFYK"
    ACCESS_TOKEN_SECRET = "cvR7lLngVHhuILRLi4wfxO42qojaVr6RGk4JJXqUoEyFl"
    
    SEARCH_QUERY = "#Pakistan OR #Urdu -is:retweet"
    ACTION_DELAY_MIN = 5
    ACTION_DELAY_MAX = 15
    BATCH_DELAY_MIN = 120
    BATCH_DELAY_MAX = 300
    MAX_RESULTS_PER_BATCH = 10
    USE_PAID_PROXY = False
    PAID_PROXY_URL = "http://user:password@host:port"

# Global variables for bot status
bot_running = False
bot_stats = {
    'tweets_processed': 0,
    'likes_count': 0,
    'retweets_count': 0,
    'errors_count': 0,
    'start_time': None,
    'current_status': 'Stopped'
}

def get_tweepy_client():
    """Creates and authenticates a Tweepy client using local IP (no proxy)."""
    try:
        # Clear any proxy settings
        if 'HTTPS_PROXY' in os.environ:
            del os.environ['HTTPS_PROXY']
        if 'HTTP_PROXY' in os.environ:
            del os.environ['HTTP_PROXY']

        client = tweepy.Client(
            consumer_key=API_KEY,
            consumer_secret=API_KEY_SECRET,
            access_token=ACCESS_TOKEN,
            access_token_secret=ACCESS_TOKEN_SECRET
        )
        auth_test = client.get_me()
        print(f"[SUCCESS] Authentication successful as @{auth_test.data.username} using local IP.")
        return client
    except Exception as e:
        print(f"[ERROR] Authentication failed using local IP. Error: {e}")
        return None

def run_automation_bot(target_usernames=None, enable_likes=True, enable_retweets=True):
    """Main automation function that can be called from Flask app."""
    global bot_running, bot_stats
    
    if bot_running:
        print("[WARNING] Bot is already running!")
        return
        
    bot_running = True
    bot_stats['start_time'] = datetime.now()
    bot_stats['current_status'] = 'Starting...'
    
    usernames = target_usernames or TARGET_USERNAMES
    
    print("[INFO] Starting bot with local IP (no proxy)...")
    client = get_tweepy_client()

    if not client:
        print("[ERROR] Critical error: Could not establish a connection to X.")
        bot_running = False
        bot_stats['current_status'] = 'Failed - Authentication Error'
        return

    print(f"[INFO] Bot started successfully! Targeting users: {', '.join(usernames)}")
    bot_stats['current_status'] = 'Running'
    log_session_start(f"Targeting users: {', '.join(usernames)}", MAX_RESULTS_PER_BATCH)

    try:
        while bot_running:
            try:
                # Cycle through each username
                for username in usernames:
                    if not bot_running:
                        break
                        
                    print(f"[INFO] Getting tweets from @{username}...")
                    
                    # Get user by username first
                    user = client.get_user(username=username)
                    if not user.data:
                        print(f"[ERROR] User @{username} not found")
                        continue
                    
                    # Get user's timeline
                    tweets = client.get_users_tweets(
                        id=user.data.id, 
                        max_results=MAX_RESULTS_PER_BATCH,
                        exclude=['retweets', 'replies']  # Only get original tweets
                    )

                    if tweets.data:
                        print(f"[INFO] Found {len(tweets.data)} tweets from @{username}...")
                        for tweet in tweets.data:
                            if not bot_running:
                                break
                                
                            try:
                                bot_stats['tweets_processed'] += 1
                                
                                # Action 1: Like the tweet
                                if enable_likes:
                                    client.like(tweet.id)
                                    bot_stats['likes_count'] += 1
                                    print(f"[LIKED] Liked tweet ID: {tweet.id} from @{username}")
                                    log_action("LIKE", tweet.id, tweet.text, success=True)
                                    
                                    # Human-like delay
                                    time.sleep(random.randint(ACTION_DELAY_MIN, ACTION_DELAY_MAX))

                                # Action 2: Retweet the tweet
                                if enable_retweets:
                                    client.retweet(tweet.id)
                                    bot_stats['retweets_count'] += 1
                                    print(f"[RETWEETED] Retweeted tweet ID: {tweet.id} from @{username}")
                                    log_action("RETWEET", tweet.id, tweet.text, success=True)

                            except tweepy.errors.Forbidden as e:
                                error_msg = str(e)
                                print(f"[WARNING] Skipped tweet ID {tweet.id}: {error_msg}")
                                bot_stats['errors_count'] += 1
                                if enable_likes:
                                    log_action("LIKE", tweet.id, tweet.text, success=False, error_msg=error_msg)
                                if enable_retweets:
                                    log_action("RETWEET", tweet.id, tweet.text, success=False, error_msg=error_msg)
                            except Exception as e:
                                bot_stats['errors_count'] += 1
                                error_msg = str(e)
                                print(f"[ERROR] Unexpected error with tweet ID {tweet.id}: {error_msg}")
                                if enable_likes:
                                    log_action("LIKE", tweet.id, tweet.text, success=False, error_msg=error_msg)
                                if enable_retweets:
                                    log_action("RETWEET", tweet.id, tweet.text, success=False, error_msg=error_msg)
                    else:
                        print(f"[INFO] No tweets found for @{username}")

            except tweepy.errors.TooManyRequests:
                print("[INFO] Rate limit exceeded. Sleeping for 15 minutes...")
                bot_stats['current_status'] = 'Rate Limited - Waiting'
                time.sleep(900)
                bot_stats['current_status'] = 'Running'
            except Exception as e:
                bot_stats['errors_count'] += 1
                print(f"[ERROR] A major error occurred during the user timeline loop: {e}")
                if "Failed to establish a new connection" in str(e):
                    print("Connection failed. Attempting to reconnect...")
                    break

            if bot_running:
                sleep_duration = random.randint(BATCH_DELAY_MIN, BATCH_DELAY_MAX)
                print(f"[INFO] Sleeping for {sleep_duration} seconds before the next cycle.")
                bot_stats['current_status'] = f'Sleeping ({sleep_duration}s)'
                time.sleep(sleep_duration)
                bot_stats['current_status'] = 'Running'
                
    except KeyboardInterrupt:
        print("[INFO] Bot stopped by user.")
    finally:
        bot_running = False
        bot_stats['current_status'] = 'Stopped'
        log_session_end(bot_stats['likes_count'], bot_stats['retweets_count'], bot_stats['errors_count'])
        print("[INFO] Bot has been stopped.")

def stop_bot():
    """Stop the automation bot."""
    global bot_running
    bot_running = False
    bot_stats['current_status'] = 'Stopping...'

def get_bot_status():
    """Get current bot status and statistics."""
    return {
        'running': bot_running,
        'stats': bot_stats.copy()
    }

if __name__ == "__main__":
    # For testing the automation directly
    run_automation_bot()