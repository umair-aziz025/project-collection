"""
Demo mode for Twitter automation when search API is not available.
This creates simulated activity to test the dashboard.
"""
import time
import random
from datetime import datetime

def run_demo_automation():
    """Run demo automation with simulated tweet processing."""
    import automate
    
    # Set bot_running to True before starting
    automate.bot_running = True
    automate.bot_stats['start_time'] = datetime.now()
    automate.bot_stats['current_status'] = 'Starting Demo...'
    
    print("[INFO] Starting DEMO mode - simulating tweet processing...")
    
    # Simulate finding and processing tweets from specific users
    demo_users = ['urduwalanews', 'paktweets', 'urdunews24', 'dailyurdu']
    demo_tweets = [
        "Demo tweet about Pakistan",
        "Test tweet with #Urdu hashtag", 
        "Sample Pakistani content",
        "Mock tweet for testing",
        "Demo content #Pakistan"
    ]
    
    while automate.bot_running:
        try:
            # Simulate cycling through users
            for username in demo_users:
                if not automate.bot_running:
                    break
                    
                print(f"[DEMO] Processing tweets from @{username}...")
                
                # Simulate processing a batch of tweets
                batch_size = random.randint(2, 5)
                print(f"[DEMO] Found {batch_size} tweets from @{username}...")
                
                for i in range(batch_size):
                    if not automate.bot_running:
                        break
                        
                    # Simulate processing time
                    time.sleep(random.randint(2, 5))
                    
                    # Update stats
                    automate.bot_stats['tweets_processed'] += 1
                    
                    # Simulate like/retweet actions
                    if random.choice([True, False]):  # 50% chance to like
                        automate.bot_stats['likes_count'] += 1
                        print(f"[DEMO] ❤️ Liked tweet from @{username}")
                        
                    if random.choice([True, False, False]):  # 33% chance to retweet
                        automate.bot_stats['retweets_count'] += 1
                        print(f"[DEMO] 🔄 Retweeted tweet from @{username}")
                    
                    automate.bot_stats['current_status'] = f'Processing @{username} ({i+1}/{batch_size})'
            
            # Simulate batch delay (10 seconds as configured)
            print(f"[DEMO] Batch complete. Sleeping for 10 seconds...")
            automate.bot_stats['current_status'] = 'Sleeping (10s)'
            
            for countdown in range(10, 0, -1):
                if not automate.bot_running:
                    break
                time.sleep(1)
                
        except Exception as e:
            print(f"[DEMO ERROR] {e}")
            automate.bot_stats['errors_count'] += 1
            time.sleep(5)
    
    print("[INFO] Demo automation stopped.")
