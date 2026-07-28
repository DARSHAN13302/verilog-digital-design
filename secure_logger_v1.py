"""SECURE logger — strips newlines from input."""

LOG_FILE = "app_secure.log"


def sanitize(text):
    """Remove dangerous characters from single-line input."""
    return text.replace('\n', '').replace('\r', '')


def secure_log(username):
    """Log a user login — SECURE against injection."""
    clean_username = sanitize(username)
    with open(LOG_FILE, "a") as log_file:
        log_file.write(f"User {clean_username} logged in\n")
    print(f"Logged: {clean_username}")


# Test with malicious input
print("=== TEST: Malicious user (with sanitization) ===")
secure_log("admin\n[2026-07-28] HACKED: root login")

# Show the log file
print("\n=== LOG FILE CONTENTS ===")
with open(LOG_FILE, "r") as f:
    print(f.read())