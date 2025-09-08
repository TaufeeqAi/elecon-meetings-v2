from typing import Any, Dict, List, Union

def format_response(data: Any, message: str = "Success", status_code: int = 200) -> Dict[str, Any]:
    """
    Standardizes API response format.
    """
    return {
        "status_code": status_code,
        "message": message,
        "data": data,
    }

def format_error_response(detail: Union[str, List[str]], status_code: int = 400) -> Dict[str, Any]:
    """
    Standardizes API error response format.
    """
    return {
        "status_code": status_code,
        "message": "Error",
        "detail": detail,
    }