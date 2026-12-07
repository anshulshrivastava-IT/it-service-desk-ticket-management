# Ticket 04 — `#904704`: No Internet Connectivity on Workstation (Amit Sharma)

* **Status:** Resolved
* **Priority:** Normal
* **Department:** IT Support
* **Closed By:** anshul shrivastava
* **Requester:** Amit Sharma (`amit.sharma@example.com`, Finance)
* **Workstation:** `Client-01`
* **Help Topic:** Report a Problem

## Summary
Amit Sharma (Finance) reported having no internet connectivity from his workstation, caused by the Ethernet network adapter being disabled on `Client-01`.

## Symptoms & Initial Observation
* Under **Settings > Network & internet > Advanced network settings** on `Client-01`, the **Ethernet** adapter (`corp.local | Intel(R) PRO/1000 MT Desktop Adapter`) showed an **Enable** action button, indicating the adapter was disabled.
* Ticket `#904704` (`No internet connectivity on workstation`) was created in osTicket on `12/6/26` at `9:26 PM`.

## Root Cause & Resolution Steps
1. Reviewed the ticket in osTicket and transferred it to **IT Support** (`12/6/26` at `9:31 PM`).
2. Checked **Advanced network settings** on `Client-01` and confirmed the Ethernet network adapter (`Intel(R) PRO/1000 MT Desktop Adapter`) was disabled.
3. Re-enabled the Ethernet adapter so the button switched to **Disable** (indicating active state) and verified connectivity restoration.
4. Posted an internal note documenting the disabled Ethernet adapter and restoration on `Client-01`, replied to Amit confirming the network adapter was re-enabled and internet access was working, and closed the ticket as **Resolved** (`12/6/26` at `9:32 PM`).

## Verification
* Confirmed the **Ethernet** (`Intel(R) PRO/1000 MT Desktop Adapter`) adapter was enabled under **Advanced network settings** on `Client-01`.
* Confirmed Ticket `#904704` status was set to **Resolved** under **IT Support** and closed by `anshul shrivastava`.

## Evidence & Screenshots
* [01-client01-no-internet.png](../screenshots/troubleshooting/ticket-04/01-client01-no-internet.png)
* [02-osticket-ticket04-submitted.png](../screenshots/troubleshooting/ticket-04/02-osticket-ticket04-submitted.png)
* [03-client01-internet-restored.png](../screenshots/troubleshooting/ticket-04/03-client01-internet-restored.png)
* [04-osticket-ticket04-notes-and-closed.png](../screenshots/troubleshooting/ticket-04/04-osticket-ticket04-notes-and-closed.png)
```[cite: 14, 15, 16, 17]

