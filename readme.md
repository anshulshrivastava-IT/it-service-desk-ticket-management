# IT Service Desk & Ticket Management Lab (osTicket v1.18.4)

An end-to-end IT Service Desk documentation and lab project built with **osTicket (`v1.18.4`)** on a Windows 11 host (`HP Pavilion 15`, 16 GB RAM) running **XAMPP** (Apache + PHP 8.2.12) and standalone **MySQL Server 8.0.45**, paired with an **Oracle VM VirtualBox** Active Directory environment (`corp.local`) featuring `DC01-WinServer2022` and `Client-01`.

## Architecture & Environment

- **Service Desk Stack (Windows 11 Host):**
  - **Ticketing System:** osTicket `v1.18.4` (`http://localhost/osticket/` user portal, `http://localhost/osticket/scp/` staff/admin panel)
  - **Web & PHP Runtime:** XAMPP Apache (ports `80` and `443`) with PHP `8.2.12` (`gd` and `intl` enabled)
  - **Database:** Standalone MySQL Server `8.0.45` (`MySQL80` on `127.0.0.1:3306`, database `osticket`, user `osticket_user`, `utf8mb4`)
- **VirtualBox Lab (`corp.local`):**
  - **Domain Controller:** `DC01-WinServer2022` (`DC-01.corp.local`, lab reference IP `192.168.10.10`) with OUs (`Sales`, `HR`, `IT`), security groups (`GRP-SALES`, `GRP-HR`, `GRP-IT`), GPOs (`Test-Sales-Restriction`, `Map-CorpShare-Drive`), and shared folder `\\DC01-WinServer2022\CorpShare`
  - **Client Workstation:** `Client-01` (Windows 11 domain-joined VM) used for testing user scenarios, network/DNS/DHCP checks, software/print/update issues, and incident evidence captures

## Repository Structure

```text
IT-Service-Desk-Ticket-Management/
├── .gitignore
├── README.md
├── assets/
│   ├── Active Directory Structure Diagram.jpg
│   ├── osTicket Architecture.webp
│   └── Windows 11 IT Lab Network Topology.jpg
├── commands-and-scripts/
├── documentation/
│   ├── environment-setup.md
│   ├── escalation-procedure.md
│   ├── osticket-installation.md
│   ├── ticket-lifecycle.md
│   ├── troubleshooting-methodology.md
│   └── user-agent-configuration.md
├── incidents/
└── screenshots/
```

## Diagrams

- **Active Directory Structure:** `assets/Active Directory Structure Diagram.jpg`
- **Network Topology:** `assets/Windows 11 IT Lab Network Topology.jpg`
- **osTicket Architecture & Workflow:** `assets/osTicket Architecture.webp`

## What's Inside

### 1. Service Desk & Lab Documentation (`documentation/`)
- `osticket-installation.md` — XAMPP, PHP 8.2.12, standalone MySQL 8.0.45 setup, database creation, installation steps, and hardening
- `environment-setup.md` — Host hardware/OS and VirtualBox VM environment configuration
- `user-agent-configuration.md` — Active Directory OUs/groups/GPOs, osTicket users and departments, and agent/admin responsibilities
- `ticket-lifecycle.md` — Ticket intake, triage, prioritization, replies, internal notes, escalation/resolution, and closure
- `troubleshooting-methodology.md` — Structured diagnostic steps using `ipconfig`, `ping`, `nslookup`, Windows services/CLI tools (`sc query`, `winget`, `UsoClient`), and AD checks
- `escalation-procedure.md` — L1-to-L2 escalation triggers, handoff documentation standards, real examples, and post-escalation verification

### 2. Documented Tickets (`incidents/`)
12 ticket records across **HR**, **Finance**, and **Sales** (involving users including Pooja Mehta, Amit Sharma, Rahul Mishra, and Priya Verma) covering account/access issues, DNS/network/VPN failures, printing, Windows updates, and software requests:
- **11 Resolved Tickets** handled through structured triage, workstation/AD diagnostics, internal notes, user replies, and resolution
- **1 Escalated Ticket** — Ticket 07 (`#428214`, VPN failure) raised to **High** priority and escalated to L2

### 3. Scripts, Captures & Hygiene
- `commands-and-scripts/` — Diagnostic and lab commands/scripts used during testing
- `screenshots/` — Evidence captures from osTicket and lab machines
- `.gitignore` — Excludes OS clutter, temporary/log files, local DB dumps, secrets, and `ost-config.php` (using placeholder `@example.com` test addresses where needed)