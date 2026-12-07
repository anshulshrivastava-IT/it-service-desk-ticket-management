# Ticket 12 — `#666955`: Software Installation Request (`7-Zip 24.09 (x64)`) (Priya Verma)

* **Status:** Resolved
* **Priority:** Normal
* **Department:** IT Support
* **Closed By:** anshul shrivastava
* **Requester:** Priya Verma (`priya.verma@example.com`, `Sales` OU; ticket prompt notes Neha's software request scenario)
* **Workstation:** `Client-01`
* **Application:** 7-Zip (`7-Zip 24.09 (x64)`, `C:\Program Files\7-Zip\7z.exe`)
* **Help Topic:** Report a Problem

## Summary
Priya Verma (`Sales`) requested installation of the approved business utility `7-Zip` on `Client-01` to extract and compress archive files for daily Sales work.

## Symptoms & Initial Observation
* Checking `Client-01` via Command Prompt confirmed `7-Zip` was not installed (`where 7z` returned `INFO: Could not find files for the given pattern(s).` and `dir "C:\Program Files\7-Zip"` returned `File Not Found`), while `winget` commands failed with `0x8a15000f : Data required by the source is missing`.
* Ticket `#666955` (`Software installation request`) was created in osTicket on `12/7/26` at `10:05 PM`.

## Root Cause & Resolution Steps
1. Reviewed the ticket in osTicket, transferred it to **IT Support**, and claimed it under `anshul shrivastava` (`12/7/26` at `10:16 PM`).
2. Checked `Client-01` via `where 7z` and `dir "C:\Program Files\7-Zip"`, ran `winget source reset --force` after encountering `winget` source error `0x8a15000f`, and completed installation of `7-Zip 24.09 (x64)`.
3. Verified the installation directory and executable at `C:\Program Files\7-Zip\7z.exe`.
4. Posted an internal note documenting the `where 7z` check, `winget source reset --force` after `0x8a15000f`, installation of `7-Zip 24.09 (x64)`, and `7z.exe` verification; sent a customer reply to Priya; and closed the ticket as **Resolved** (`12/7/26` at `10:18 PM`).

## Verification
* Confirmed `dir "C:\Program Files\7-Zip"` listed `7z.exe` and running `"C:\Program Files\7-Zip\7z.exe"` output `7-Zip 24.09 (x64)` command usage.
* Confirmed Ticket `#666955` status was set to **Resolved** under **IT Support** and closed by `anshul shrivastava`.

## Evidence & Screenshots
* [1-client01-app-not-installed.png](../screenshots/troubleshooting/ticket-12/1-client01-app-not-installed.png)
* [02-osticket-ticket12-submitted.png](../screenshots/troubleshooting/ticket-12/02-osticket-ticket12-submitted.png)
* [03-client01-app-installed-verified.png](../screenshots/troubleshooting/ticket-12/03-client01-app-installed-verified.png)
* [04-osticket-ticket12-notes-and-closed.png](../screenshots/troubleshooting/ticket-12/04-osticket-ticket12-notes-and-closed.png)
```[cite: 41, 42, 43, 44]