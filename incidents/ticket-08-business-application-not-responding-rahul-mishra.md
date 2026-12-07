# Ticket 08 — `#332985`: Business Application Not Responding (`Notepad.exe`) (Rahul Mishra)

* **Status:** Resolved
* **Priority:** Normal
* **Department:** IT Support
* **Closed By:** anshul shrivastava
* **Requester:** Rahul Mishra (`rahul.mishra@example.com`, Domain Account: `rahul.mishra@corp.local`, `Sales` OU)
* **Workstation:** `Client-01`
* **Application / Process:** Notepad (`Notepad.exe`, hung PID `10444`)
* **Help Topic:** Report a Problem

## Summary
Rahul Mishra (`Sales`) reported that his business document editor (`Notepad`) froze and stopped responding on `Client-01` while updating Sales notes, preventing normal closing or typing.

## Symptoms & Initial Observation
* In **Task Manager > Details** on `Client-01`, `Notepad.exe` (`PID 10444`, user `rahul.mishra`) showed status `Suspended` while the editor window was unresponsive.
* Ticket `#332985` (`Business application not responding`) was created in osTicket on `12/7/26` at `8:13 PM`.

## Root Cause & Resolution Steps
1. Reviewed the ticket in osTicket, transferred it to **IT Support**, and claimed it under `anshul shrivastava` (`12/7/26` at `8:17 PM`).
2. Inspected **Task Manager > Details** on `Client-01` and identified `Notepad.exe` (`PID 10444`) in a `Suspended` / unresponsive state.
3. Terminated the frozen `Notepad.exe` process via Task Manager, verified system CPU and memory utilization remained normal, and relaunched the application.
4. Posted an internal note documenting the `Suspended` process (`PID 10444`), termination, resource check, and relaunch; sent a customer reply to Rahul; and closed the ticket as **Resolved** (`12/7/26` at `8:18 PM`).

## Verification
* Confirmed the relaunched Notepad window accepted text input (`hey now this is working!`) and appeared in **Task Manager > Details** (`Notepad.exe`, `PID 9388`) with status `Running`.
* Confirmed Ticket `#332985` status was set to **Resolved** under **IT Support** and closed by `anshul shrivastava`.

## Evidence & Screenshots
* [01-client01-app-not-responding.png](../screenshots/troubleshooting/ticket-08/01-client01-app-not-responding.png)
* [02-osticket-ticket08-submitted.png](../screenshots/troubleshooting/ticket-08/02-osticket-ticket08-submitted.png)
* [03-client01-app-restarted-working.png](../screenshots/troubleshooting/ticket-08/03-client01-app-restarted-working.png)
* [04-osticket-ticket08-notes-and-closed.png](../screenshots/troubleshooting/ticket-08/04-osticket-ticket08-notes-and-closed.png)
```[cite: 29, 30, 31, 32]