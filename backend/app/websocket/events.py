class WebSocketEvent:
    # General events
    CONNECT = "connect"
    DISCONNECT = "disconnect"
    ERROR = "error"

    # Room management events
    JOIN_ROOM = "join_room"
    LEAVE_ROOM = "leave_room"
    SEND_ROOM_MESSAGE = "send_room_message"

    # Application-specific events (from GEMINI.md)
    MEETING_STATUS_UPDATED = "meeting_status_updated"
    TRANSCRIPT_CHUNK_READY = "transcript_chunk_ready"
    SUMMARY_GENERATED = "summary_generated"
    ANALYTICS_UPDATED = "analytics_updated"
    CHAT_MESSAGE = "chat_message"
    FILE_UPLOAD_PROGRESS = "file_upload_progress"
