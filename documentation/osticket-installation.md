# osTicket Installation and Environment Setup

## Overview
This document records the local environment preparation, installation, and post-install verification for **osTicket** (`v1.18.4`) on a Windows 11 host (`HP Pavilion 15`, 16 GB RAM). User accounts, departments, agents, the 12 simulated tickets across HR, Finance, and Sales, and incident troubleshooting steps are documented separately during project execution.

## Architecture Decisions
- **Web Server & PHP Runtime:** Using **XAMPP** on Windows 11 to provide **Apache** (ports `80` and `443`) and **PHP 8.2.12** locally.
- **Database Engine:** Using the existing standalone **MySQL Server 8.0.45** (`MySQL80` Windows service, set to **Automatic**) rather than XAMPP's bundled MariaDB.
  - *Reason:* Standalone MySQL Server was already running on port `3306`, preventing XAMPP's MariaDB from binding to port `3306` without changing ports or installing a redundant database server.
- **MySQL Client Selection:** Using the official MySQL 8.0 client (`C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe`) instead of XAMPP's MariaDB `mysql.exe` client, which raised a `caching_sha2_password.dll` error when connecting to standalone MySQL 8.0.
- **Dedicated Database & Service Account:** Isolating osTicket data in its own database (`osticket`, `utf8mb4` / `utf8mb4_unicode_ci`) with a dedicated local database user (`osticket_user` on `localhost` and `127.0.0.1`) so existing databases (`anshul`, `anshuldb`, `blinkit_db`, `olist_ecommerce`, `superstore_db`, and others) remain untouched.

## Completed Steps

### 1. Installed XAMPP and Verified PHP 8.2.12
Installed XAMPP on Windows 11 and verified the bundled PHP version:

```cmd
php -v
```

Confirmed PHP `8.2.12` is available.

### 2. Started Apache in XAMPP Control Panel
Opened the **XAMPP Control Panel** and started **Apache** (ports `80` and `443`), confirming it reached a running state.

### 3. Verified Standalone MySQL Server 8.0.45 (`MySQL80`)
Confirmed the standalone MySQL Server `8.0.45` service (`MySQL80`) is running with startup type set to **Automatic**, and verified connectivity over `127.0.0.1:3306`:

```cmd
"C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe" -u root -p -h 127.0.0.1 -P 3306 -e "SELECT VERSION();"
```

### 4. Created the Dedicated `osticket` Database
Connected via the official MySQL 8.0 client and created a dedicated database for osTicket without altering existing databases:

```sql
CREATE DATABASE osticket
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

SHOW DATABASES;
```

### 5. Created and Verified Dedicated MySQL User (`osticket_user`)
Created `osticket_user` for `localhost` and `127.0.0.1`, granted privileges scoped to `osticket.*`, and verified login via the official MySQL 8.0 client:

```sql
CREATE USER 'osticket_user'@'localhost' IDENTIFIED BY '<REDACTED>';
CREATE USER 'osticket_user'@'127.0.0.1' IDENTIFIED BY '<REDACTED>';

GRANT ALL PRIVILEGES ON osticket.* TO 'osticket_user'@'localhost';
GRANT ALL PRIVILEGES ON osticket.* TO 'osticket_user'@'127.0.0.1';

FLUSH PRIVILEGES;
```

```cmd
"C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe" -u osticket_user -p -h 127.0.0.1 -P 3306
```

### 6. Checked and Enabled Required PHP Extensions
Checked loaded PHP modules via `C:\xampp\php\php.exe -m`, enabled `gd` and `intl` in `C:\xampp\php\php.ini`, restarted Apache, and re-verified loaded extensions.

### 7. Extracted osTicket, Completed Installer Wizard (`v1.18.4`), and Verified Admin Panel
Copied the contents of the osTicket `upload` directory into `C:\xampp\htdocs\osticket\`, opened `http://localhost/osticket/setup/install.php`, confirmed prerequisites passed, copied `include\ost-sampleconfig.php` to `include\ost-config.php`, completed the database (`127.0.0.1`, `osticket`, `osticket_user`) and admin setup, and verified access to the **Admin Control Panel** (`http://localhost/osticket/scp/settings.php`) with the helpdesk **Online**.

### 8. Completed Post-Install Hardening
Set `C:\xampp\htdocs\osticket\include\ost-config.php` to read-only, removed/renamed `C:\xampp\htdocs\osticket\setup\`, and confirmed the config file write-access warning no longer appears in the Admin Control Panel.