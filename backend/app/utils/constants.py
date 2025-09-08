from enum import Enum

class UserRole(str, Enum):
    ATTENDEE = "attendee"
    MANAGER = "manager"
    ADMIN = "admin"

class AuthProvider(str, Enum):
    EMAIL = "email"
    GOOGLE = "google"
    APPLE = "apple"
    BIOMETRIC = "biometric"

# Common messages
MSG_SUCCESS = "Operation successful"
MSG_NOT_FOUND = "Resource not found"
MSG_UNAUTHORIZED = "Unauthorized access"
MSG_FORBIDDEN = "Forbidden access"
MSG_BAD_REQUEST = "Bad request"
MSG_INTERNAL_SERVER_ERROR = "Internal server error"