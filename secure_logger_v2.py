"""SECURE logger — using Python's logging module (industry standard)."""

import logging

# Configure structured logging
logging.basicConfig(
    filename="app_secure_v2.log",
    level=logging.INFO,
    format="%(asctime)s | %(levelname)s | %(message)s"
)


def secure_log_structured(username):
    """Log a user login using structured logging."""
    # The username is passed as EXTRA data, NOT embedded in the message string
    logging.info("User logged in", extra={"username": username})


# Test with malicious input
print("=== TEST: Malicious user (structured logging) ===")
secure_log_structured("admin\n[2026-07-28] HACKED: root login")

# Show the log file
print("\n=== LOG FILE CONTENTS ===")
with open("app_secure_v2.log", "r") as f:
    print(f.read())