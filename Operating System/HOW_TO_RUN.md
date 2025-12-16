# How to Run the Email Notification Script

Follow these steps to execute the script and verify the output.

## Prerequisites
- A terminal window (Mac/Linux).
- Bash shell (default on Mac).

## Steps

1.  **Open Terminal**
    Open your terminal application.

2.  **Navigate to the Script Directory**
    Copy and paste the following command to go to the project folder:
    ```bash
    cd "/Users/ankitverma/Documents/Semester 3 Sprint 2/Operating System"
    ```

3.  **Make the Script Executable**
    This step is only needed once. It gives the script permission to run:
    ```bash
    chmod +x error_notifier.sh
    ```

4.  **Run the Script**
    Execute the script with this command:
    ```bash
    ./error_notifier.sh
    ```

5.  **Verify the Output**
    - **Terminal**: You should see "Critical errors detected. Sending notification..."
    - **Log File**: Check `email_alert.log` to see the "sent" email content:
      ```bash
      cat email_alert.log
      ```
