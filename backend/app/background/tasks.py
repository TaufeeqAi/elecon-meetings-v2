from app.background.celery_app import celery_app
import time

@celery_app.task(acks_late=True)
def example_task(word: str) -> str:
    print(f"Executing example task with word: {word}")
    time.sleep(5) # Simulate a long-running task
    result = f"Processed {word} at {time.time()}"
    print(f"Task finished: {result}")
    return result

@celery_app.task
def compute_dashboard_stats(user_id: int | None = None):
    # Placeholder for actual dashboard stats computation logic
    print(f"Computing dashboard stats for user_id: {user_id if user_id else 'all users'}")
    time.sleep(2)
    print("Dashboard stats computation finished.")
    return {"status": "completed", "user_id": user_id, "timestamp": time.time()}
