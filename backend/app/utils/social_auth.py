from typing import Dict, Any

async def verify_google_token(token: str) -> Dict[str, Any] | None:
    # Placeholder for Google token verification logic
    # In a real application, this would call Google's OAuth API
    # and return user information if the token is valid.
    if token == "mock_google_token":
        return {"email": "test@google.com", "name": "Test User Google"}
    return None

async def verify_apple_token(token: str) -> Dict[str, Any] | None:
    # Placeholder for Apple token verification logic
    # In a real application, this would call Apple's OAuth API
    # and return user information if the token is valid.
    if token == "mock_apple_token":
        return {"email": "test@apple.com", "name": "Test User Apple"}
    return None
