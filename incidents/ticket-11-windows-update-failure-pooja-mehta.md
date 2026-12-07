# Ticket 11 — `#506370`: Windows Update Failure (Pooja Mehta)

* **Status:** Resolved
* **Priority:** Normal
* **Department:** IT Support
* **Closed By:** anshul shrivastava
* **Requester:** Pooja Mehta (`pooja.mehta@example.com`, Domain Account: `pooja.mehta@corp.local`, `HR` OU)
* **Workstation:** `Client-01`
* **Help Topic:** Report a Problem

## Summary
Pooja Mehta (`HR`) reported that Windows Update on `Client-01` repeatedly failed or stayed stuck while attempting to download and install an available update.

## Symptoms & Initial Observation
* On `Client-01`, **Settings > Windows Update** showed **Working on updates...** stalled with the **Download & install all** button disabled.
* Ticket `#506370` (`Windows Update failure`) was created in osTicket on `12/7/26` at `9:41 PM`.

## Root Cause & Resolution Steps
1. Reviewed the ticket in osTicket, transferred it to **IT Support**, and claimed it under `anshul shrivastava` (`12/7/26` at `9:49 PM`).
2. Identified that Windows Update was stuck with update services interrupted on `Client-01`.
3. Stopped and restarted the `wuauserv` and `bits` services in an elevated Command Prompt (`net stop wuauserv`, `net stop bits`, `net start bits`, `net start wuauserv`), confirmed `wuauserv` was `RUNNING` via `sc query wuauserv`, and triggered a fresh scan (`UsoClient StartScan`).
4. Posted an internal note documenting the `wuauserv` and `bits` service restart, `sc query wuauserv` verification, and `UsoClient StartScan`; sent a customer reply to Pooja; and closed the ticket as **Resolved** (`12/7/26` at `9:49 PM`).

## Verification
* Confirmed Windows Update resumed active progress on `Client-01`, showing `2026-11 Security Update (KB5132061) (26300.9974)` at `Downloading - 98%`.
* Confirmed Ticket `#506370` status was set to **Resolved** under **IT Support** and closed by `anshul shrivastava`.

## Evidence & Screenshots
* [01-client01-windows-update-failed.png](../screenshots/troubleshooting/ticket-11/01-client01-windows-update-failed.png)
* [02-osticket-ticket11-submitted.png](../screenshots/troubleshooting/ticket-11/02-osticket-ticket11-submitted.png)
* [03-client01-wuauserv-restarted-checked.png](../screenshots/troubleshooting/ticket-11/03-client01-wuauserv-restarted-checked.png)
* [04-osticket-ticket11-notes-and-closed.png](../screenshots/troubleshooting/ticket-11/04-osticket-ticket11-notes-and-closed.png)
```[cite: 37, 38, 39, 40]