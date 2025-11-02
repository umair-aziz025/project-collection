import logging
import os
from datetime import datetime

def setup_logging():
    """Set up logging configuration for the Twitter automation app."""
    
    # Create logs directory if it doesn't exist
    logs_dir = os.path.join(os.path.dirname(__file__), 'logs')
    if not os.path.exists(logs_dir):
        os.makedirs(logs_dir)
    
    # Create log filename with timestamp
    timestamp = datetime.now().strftime('%Y%m%d_%H%M%S')
    log_filename = os.path.join(logs_dir, f'twitter_automation_{timestamp}.log')
    
    # Configure logging
    logging.basicConfig(
        level=logging.INFO,
        format='%(asctime)s - %(name)s - %(levelname)s - %(message)s',
        handlers=[
            logging.FileHandler(log_filename),
            logging.StreamHandler()
        ]
    )
    
    return logging.getLogger(__name__)

def log_action(action_type, tweet_id, tweet_text, success=True, error_msg=None):
    """Log automation actions with detailed information."""
    logger = logging.getLogger(__name__)
    
    if success:
        logger.info(f"SUCCESS: {action_type} - Tweet ID: {tweet_id} - Text: {tweet_text[:50]}...")
    else:
        logger.error(f"FAILED: {action_type} - Tweet ID: {tweet_id} - Error: {error_msg}")

def log_proxy_test(proxy_ip, proxy_port, success=True, response_time=None, error_msg=None):
    """Log proxy testing results."""
    logger = logging.getLogger(__name__)
    
    if success:
        logger.info(f"PROXY OK: {proxy_ip}:{proxy_port} - Response time: {response_time:.2f}s")
    else:
        logger.warning(f"PROXY FAILED: {proxy_ip}:{proxy_port} - Error: {error_msg}")

def log_session_start(search_query, batch_size):
    """Log the start of an automation session."""
    logger = logging.getLogger(__name__)
    logger.info(f"SESSION START: Query='{search_query}' Batch size={batch_size}")

def log_session_end(total_likes, total_retweets, errors_count):
    """Log the end of an automation session with statistics."""
    logger = logging.getLogger(__name__)
    logger.info(f"SESSION END: Likes={total_likes} Retweets={total_retweets} Errors={errors_count}")
