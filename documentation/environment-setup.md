# Environment Setup

## Overview
This document outlines the host hardware, operating system, virtualized lab context, web/application stack, database configuration, and network layout used for the local **osTicket** (`v1.18.4`) IT Service Desk project.

## Host Machine Specifications
- **Model:** HP Pavilion 15
- **Processor:** 12th Generation Intel Core i5
- **Memory (RAM):** 16 GB
- **Storage:** 512 GB SSD
- **Graphics:** Intel Iris Xe (integrated)
- **Host Operating System:** Windows 11

## Virtualization & Lab Context
- **Hypervisor:** Oracle VM VirtualBox on the Windows 11 host.
- **Reused Virtual Machines:**
  - **`DC01-WinServer2022` (Windows Server 2022):** 4096 MB (4 GB) base memory, 2 vCPUs (100% cap), PIIX3 chipset, I/O APIC enabled (used for Active Directory homelab work including Sales, HR, and IT Organizational Units, as well as ticket troubleshooting such as group membership and password resets).
  - **`Client-01` (Windows 11):** 4096 MB (4 GB) base memory, 4 vCPUs (100% cap), PIIX3 chipset, TPM 2.0, I/O APIC, UEFI, and Secure Boot enabled; `VBoxSVGA` graphics controller with 128 MB video memory and 1 virtual monitor (100% scale, 3D acceleration off).
- **Project Scope & Resource Note:** Both VirtualBox VMs (`DC01-WinServer2022` and `Client-01`) are reused lab machines carried over from homelab work rather than the hosting tier for osTicket `v1.18.4` (which runs on the Windows 11 host via XAMPP and standalone MySQL Server `8.0.45`), though `Client-01` and `DC01-WinServer2022` were used for reproducing and resolving the 12 tickets (including capturing some tickets from an existing logged-in session such as `pooja.mehta` or `rahul.mishra`). Their combined 8 GB RAM allocation leaves headroom on the 16 GB host for Windows 11, Apache, and MySQL.

## Application & Database Stack
- **Web Server & PHP Runtime:** XAMPP providing **Apache** (ports `80` and `443`) and **PHP 8.2.12** (`gd` and `intl` extensions enabled).
- **Database Engine:** Standalone **MySQL Server 8.0.45** running as the `MySQL80` Windows service (Startup Type: **Automatic**) on port `3306`.
- **Database Client:** Official MySQL 8.0 CLI (`C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe`) used to avoid `caching_sha2_password` authentication errors encountered with XAMPP's bundled MariaDB client.
- **Project Database & Account:** Dedicated `osticket` database (`utf8mb4` / `utf8mb4_unicode_ci`) accessed via `osticket_user` (`localhost` and `127.0.0.1`) with privileges scoped to `osticket.*`.
- **Service Desk Application:** osTicket `v1.18.4` deployed under `C:\xampp\htdocs\osticket\`.

## Network & System Architecture
- **Local Access URLs:**
  - End-user portal: `http://localhost/osticket/`
  - Staff / Admin Control Panel: `http://localhost/osticket/scp/`
- **Loopback & Port Layout:** Apache listens on local HTTP/HTTPS ports (`80` / `443`) while standalone MySQL Server `8.0.45` listens on `127.0.0.1:3306` so XAMPP's bundled MariaDB does not collide on port `3306`.