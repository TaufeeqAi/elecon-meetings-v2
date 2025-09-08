from celery.schedules import crontab

# Example periodic tasks configuration
CELERY_BEAT_SCHEDULE = {
    'compute-daily-dashboard-stats': {
        'task': 'app.background.tasks.compute_dashboard_stats',
        'schedule': crontab(minute=0, hour=0), # Run daily at midnight
        'args': (None,) # Compute for all users
    },
    'compute-hourly-dashboard-stats': {
        'task': 'app.background.tasks.compute_dashboard_stats',
        'schedule': crontab(minute=0), # Run every hour
        'args': (None,)
    },
    # Add more scheduled tasks here
}
