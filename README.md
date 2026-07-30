# Bash Utilities Collection 🚀

A repository containing useful Bash scripts to automate routine tasks, including system backups and bulk user administration.

---

## 1. Automated System Backup & S3 Upload Script (`backup_to_s3.sh`)

This script automates the process of compressing a local directory into a `.tar.gz` archive, maintaining detailed operation logs, and securely uploading the backup file to an **AWS S3 bucket** (configured with a custom endpoint/local simulated S3 environment).

### 🔍 Key Features
* **Automated Archiving:** Compresses the target directory with a precise timestamp up to the second (`%m-%d-%y_%H_%M_%S`).
* **Dependency Check:** Automatically verifies if the AWS CLI tool is installed before execution.
* **Smart Error Handling:** 
  * Checks if the archive file name already exists to prevent overwriting.
  * Verifies the upload status and logs successes or failures accurately.
* **Persistent Logging:** Outputs all console messages simultaneously to a local logfile (`logfile.log`) using `tee`.

### 🛠️ Prerequisites & Configuration
Before running the script, ensure you have the following ready:
1. **AWS CLI Installed:** The script will fail gracefully with exit code `2` if it's missing.
2. **S3 Mock/Local Server:** The script uses a custom endpoint `--endpoint-url=http://127.0.0.1:5000` (ideal for local testing environments like LocalStack or custom S3 mocks). Change this to standard AWS endpoints if moving to production.

### ⚙️ Script Variables
Open the script file and customize these variables at the top to match your specific system paths:
* `Backup_file`: The source folder you want to back up (e.g., `/home/your_username/bash`).
* `Dest`: The destination folder where local archives are saved (e.g., `/home/your_username/backup`).
* `LOG_FILE`: Path to save the execution logs (e.g., `/home/your_username/backup/logfile.log`).
* `S3_BUCKET`: The target AWS S3 bucket name (Default: `my-backup-bucket`).

### 🚀 How to Use
1. **Make the script executable:**
   ```bash
   chmod +x backup_to_s3.sh
   ```
2. **Run the script:**
   ```bash
   ./backup_to_s3.sh
   ```
3. **Check the logs:**
   ```bash
   # View the generated log file
   cat logfile.log
   ```

---

## 2. Bulk User Creation Script (`bulk_user_creation.sh`)

This script automates system administration tasks by reading a comma-separated values (CSV) file and creating multiple Linux system users in bulk. It generates secure passwords, creates home directories, forces password expiration on first login, and exports the login credentials.

### 🔍 Key Features
* **Privilege Enforcement:** Automatically checks the user ID (`$UID`) to ensure the script runs with strict `root` privileges.
* **File Validation:** Verifies the existence of the source data file (`employee.csv`) before initializing the pipeline.
* **Automated Secure Passwords:** Generates highly secure, unique 12-character random passwords using `openssl rand -base64 12`.
* **Standardized Account Setup:**
  * Creates a personal home directory for each new user (`useradd -m`).
  * Attaches the employee's full name as a system comment attribute (`-c`).
* **Enforced First-Time Password Reset:** Uses `chage -d 0` to require the user to change their temporary password immediately upon their very first login.
* **Secure Output Export:** Saves all generated usernames along with their corresponding passwords securely into an external `out.txt` ledger for admin distribution.

### 📊 Input CSV Format Requirements
The script expects a file named `employee.csv` located within the exact same directory as the script. The CSV file must format fields dynamically without structural headers, separated by standard comma notation. 

**Example `employee.csv` Layout:**
```csv
johndoe,John Doe
janesmith,Jane Smith
mjd66,Majed Alloh
```

### 🚀 How to Use
1. **Prepare the database:** Ensure your `employee.csv` file is formatted correctly and placed in the same directory.
2. **Make the script executable:**
   ```bash
   chmod +x bulk_user_creation.sh
   ```
3. **Execute with mandatory root/sudo privileges:**
   ```bash
   sudo ./bulk_user_creation.sh
   ```
4. **Retrieve credentials:** Access the generated user-password map:
   ```bash
   cat out.txt
   ```

---

## 📜 License
This utilities collection is open-source software licensed under the MIT License.
