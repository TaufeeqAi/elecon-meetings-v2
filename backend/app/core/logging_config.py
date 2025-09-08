# logging setup
# [cite: 484]
import logging
from logging.config import dictConfig

class LogConfig:
    # Basic logging config, can be expanded later
    LOGGING_CONFIG = {
        "version": 1,
        "disable_existing_loggers": False,
        "formatters": {
            "default": {
                "()": "uvicorn.logging.DefaultFormatter",
                "fmt": "%(levelprefix)s %(asctime)s - %(message)s",
                "datefmt": "%Y-%m-%d %H:%M:%S",
            },
        },
        "handlers": {
            "default": {
                "formatter": "default",
                "class": "logging.StreamHandler",
                "stream": "ext://sys.stderr",
            },
        },
        "loggers": {
            "root": {"handlers": ["default"], "level": "INFO"},
        },
    }

def setup_logging():
    dictConfig(LogConfig.LOGGING_CONFIG)