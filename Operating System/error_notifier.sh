#!/bin/bash

# Configuration
ADMIN_EMAIL="ad@example.com"
LOG_FILES=("/Users/ankitverma/Documents/Semester 3 Sprint 2/Operating System/sample.log")
EMAIL_LOG_FILE="email_alert.log"

# Function to scan logs for errors
scan_logs() {
    local file=$1
    if [ -f "$file" ]; then
        grep "ERROR" "$file"
    else
        echo "File not found: $file"
        return 1
    fi
}

# Function to send email (simulated for local environment)
send_email() {
    local subject=$1
    local body=$2
    local timestamp=$(date "+%Y-%m-%d %H:%M:%S")
    
    # Log to file regardless of sending method
    echo "------------------------------------------------------------------------------------------------------------------------------------------------------" >> "$EMAIL_LOG_FILE"
    echo "Timestamp: $timestamp" >> "$EMAIL_LOG_FILE"
    echo "To: $ADMIN_EMAIL" >> "$EMAIL_LOG_FILE"
    echo "Subject: $subject" >> "$EMAIL_LOG_FILE"
    echo "Body:" >> "$EMAIL_LOG_FILE"
    echo "$body" >> "$EMAIL_LOG_FILE"
    echo "------------------------------------------------------------------------------------------------------------------------------------------------------" >> "$EMAIL_LOG_FILE"

    # Try to use mail command if available
    if command -v mail &> /dev/null; then
        echo "$body" | mail -s "$subject" "$ADMIN_EMAIL"
        echo "[$timestamp] Email sent to $ADMIN_EMAIL via mail command."
    else
        echo "[$timestamp] Email simulation logged to $EMAIL_LOG_FILE"
    fi
}

# Main function
main() {
    echo "Starting log scan..."
    
    errors_found=""
    
    for log_file in "${LOG_FILES[@]}"; do
        echo "Scanning $log_file..."
        found_errors=$(scan_logs "$log_file")
        
        if [ ! -z "$found_errors" ]; then
            errors_found="${errors_found}Errors found in $log_file:\n$found_errors\n\n"
        fi
    done
    
    if [ ! -z "$errors_found" ]; then
        echo "Critical errors detected. Sending notification..."
        send_email "CRITICAL: Errors detected in server logs" "$errors_found"
    else
        echo "No errors found."
    fi
    
    echo "Scan complete."
}

# Execute main
main
