# Ticket 06 — `#710601`: Printer Not Working / Stuck Print Queue (Amit Sharma)

* **Status:** Resolved
* **Priority:** Normal
* **Department:** IT Support
* **Closed By:** anshul shrivastava
* **Requester:** Amit Sharma (`amit.sharma@example.com`, Finance / Guest)
* **Workstation:** `Client-01`
* **Printer:** `Generic / Text Only`
* **Help Topic:** Report a Problem

## Summary
Amit Sharma (Finance) reported that print jobs remained stuck in the queue with an unknown/pending status and documents failed to print.

## Symptoms & Initial Observation
* On `Client-01`, the **Print Queue** for **Generic / Text Only** showed stuck `Test Page` entries (`Job 4`, `Job 5`, and `Job 6`, each `1 pages, 13.8 KB`) with `Unknown status`.
* Ticket `#710601` (`Printer not working`) was created in osTicket on `12/6/26` at `11:48 PM`.

## Root Cause & Resolution Steps
1. Reviewed the ticket in osTicket and transferred it to **IT Support** (`12/7/26` at `12:08 AM`).
2. Checked `Client-01` and confirmed multiple `Test Page` jobs (`Job 4`, `Job 5`, `Job 6`) were stuck in the `Generic / Text Only` print queue with an `Unknown status`.
3. Cleared all stuck print jobs from the queue, restored/restarted the print queue spooler state, and verified the queue was cleared.
4. Posted an internal note documenting the stuck `Generic / Text Only` print jobs, queue clearance, and spooler recovery; sent a customer reply to Amit; and closed the ticket as **Resolved** (`12/7/26` at `12:09 AM`).

## Verification
* Confirmed the **Print Queue** on `Client-01` displayed `No print jobs`.
* Confirmed Ticket `#710601` status was set to **Resolved** under **IT Support** and closed by `anshul shrivastava`.

## Evidence & Screenshots
* [01-client01-print-queue-stuck.png](../screenshots/troubleshooting/ticket-06/01-client01-print-queue-stuck.png)
* [02-osticket-ticket06-submitted.png](../screenshots/troubleshooting/ticket-06/02-osticket-ticket06-submitted.png)
* [03-client01-print-queue-cleared.png](../screenshots/troubleshooting/ticket-06/03-client01-print-queue-cleared.png)
* [04-osticket-ticket06-notes-and-closed.png](../screenshots/troubleshooting/ticket-06/04-osticket-ticket06-notes-and-closed.png)
```[cite: 21, 22, 23, 24]