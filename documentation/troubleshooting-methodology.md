# Troubleshooting Methodology

## Overview
This document defines the structured troubleshooting methodology used by the **IT Support Agent** when investigating and resolving support tickets in the **osTicket** (`v1.18.4`) service desk environment. It provides a repeatable workflow from initial problem identification through root-cause analysis, fix verification, and ticket documentation.

## Step-by-Step Troubleshooting Workflow

### 1. Identify the Actual Problem
- Read the ticket carefully to separate symptoms from the underlying issue.
- Clarify whether the problem is isolated to a single user/machine or affects a department, service, or application.
- Check recent context (such as OS version, application state, or `corp.local` domain/OU details when applicable).

### 2. Ask the Employee Relevant Questions
- Gather targeted facts without overwhelming the user, such as:
  - What exact error message or unexpected behavior appears?
  - When did the issue start, and did anything change recently (updates, logins, password changes, or new access)?
  - Can the issue be reproduced consistently, and what steps trigger it?
  - What basic steps has the employee already tried?

### 3. Check Basic Configurations
- Verify fundamental state before diving into complex diagnostics:
  - User/account status, active session, or login context.
  - Application availability, service status (such as Apache or MySQL when investigating local web/service desk issues), or basic permissions/settings.
  - Physical or virtual connection state (network adapter status, cable/Wi-Fi/VM link).

### 4. Run Command-Line Diagnostics (`ipconfig`, `ping`, `nslookup`, and Service/CLI Tools)
Use Windows Command Prompt (`cmd`) or administrative tools to check local IP configuration, reachability, DNS resolution, services, or installed software—especially on `Client-01` and `DC01-WinServer2022` (`corp.local`):

- **Check IP configuration, lease state, and gateway/DNS settings:**
  ```cmd
  ipconfig /all
  ipconfig /flushdns
  ipconfig /release
  ipconfig /renew
  ```
- **Test network reachability and latency:**
  ```cmd
  ping 127.0.0.1
  ping 192.168.10.10
  ping DC-01.corp.local
  ```
- **Verify DNS name resolution:**
  ```cmd
  nslookup corp.local
  nslookup DC-01.corp.local
  ```

### 5. Identify the Root Cause
- Correlate user reports, basic configuration checks, and command outputs to pinpoint why the failure is happening rather than treating only the surface symptom.
- Determine whether the root cause sits within L1 support scope or requires escalation under `escalation-procedure.md`.

### 6. Test the Solution
- Apply a targeted fix or workaround in a controlled manner.
- Re-test the exact scenario that failed (including re-running `ipconfig`, `ping`, or `nslookup` if network/DNS was involved) and confirm with the employee that normal work can continue.

### 7. Record the Resolution
- Document the confirmed root cause, exact steps taken, and verification result in the ticket/internal notes.
- Update or close the ticket according to `ticket-lifecycle.md` so future tickets with similar symptoms can be resolved faster.

## Quick Diagnostic Reference
| Check Area | Tool / Command | What It Helps Confirm |
| :--- | :--- | :--- |
| **IP & DNS Config** | `ipconfig /all` | Assigned IPv4 address, subnet mask, default gateway, and DNS servers |
| **Reachability** | `ping <target>` | Basic ICMP connectivity and packet loss to loopback, gateway, host, or `DC-01` |
| **Name Resolution** | `nslookup <name>` | Whether hostnames or `corp.local` domain records resolve through DNS |
| **Service / App State** | Task Manager / Services / Browser | Whether required local services or web endpoints are running and reachable |

## Scope & Application
- **Applicable Role:** IT Support Agent (`Rohan Sharma`) during L1 ticket investigation and resolution in osTicket `v1.18.4`.
- **Related Procedures:** Used alongside `ticket-lifecycle.md` (status updates and closure) and `escalation-procedure.md` (when root cause exceeds L1 scope).