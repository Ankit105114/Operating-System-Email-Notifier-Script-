# Case Study 103: Email Notification Script Report

## Overview
This report documents the implementation of the `error_notifier.sh` script, designed to automate server log monitoring and administrator notifications.

## 1. Script Modularity
The script is designed with modularity in mind, separating concerns into distinct functions:

*   **`scan_logs(file)`**: Dedicated solely to inspecting a specific log file. It accepts a filename as an argument, checks for its existence, and uses `grep` to extract error lines. This allows for easy reuse or modification of the scanning logic (e.g., changing keywords) without affecting other parts of the script.
*   **`send_email(subject, body)`**: Handles the notification logic. It abstracts away the specific method of sending emails (using `mail` command or logging to file). This makes the script adaptable to different environments where email utilities might vary.
*   **`main()`**: Orchestrates the workflow. It iterates through the list of log files, calls the scanning function, aggregates results, and triggers the email function if errors are found. This separation makes the main logic clean and easy to read.

## 2. Safety Checks
Several safety mechanisms are implemented to ensure robust operation:
*   **File Existence Check**: inside `scan_logs`, `if [ -f "$file" ]` ensures the script doesn't crash or throw obscure errors if a configured log file is missing.
*   **Command Availability**: The script checks `if command -v mail` before attempting to send an email. This prevents the script from failing in environments without the `mail` utility, falling back to a log file instead.
*   **Empty Error Check**: The `main` function only calls `send_email` `if [ ! -z "$errors_found" ]`, preventing spamming the administrator with empty emails when systems are running smoothly.

## 3. Execution Verification
The script has been tested with a `sample.log` containing mixed INFO, WARN, and ERROR messages.

**Sample Log Content (Snippet):**
```
2023-10-27 10:10:45 ERROR Database connection failed: Connection refused
...
2023-10-27 10:30:00 ERROR Critical system failure: Disk space full
```

**Detected Errors (Email Content):**
The script correctly filtered non-error lines and identified:
1.  Database connection failed
2.  Payment gateway timeout
3.  Critical system failure