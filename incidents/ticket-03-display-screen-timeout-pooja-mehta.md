# Ticket 03 — `#869881`: Screen Turns Off Too Quickly on Client-01 (Pooja Mehta)

* **Status:** Resolved
* **Priority:** Normal
* **Department:** IT Support
* **Closed By:** anshul shrivastava
* **Requester:** Pooja Mehta (`pooja.mehta@example.com`, Domain Account: `pooja.mehta@corp.local`, `HR` OU)
* **Workstation:** `Client-01`
* **Help Topic:** Report a Problem

## Summary
Pooja Mehta's display on `Client-01` turned off after only 1 minute of inactivity on both plugged-in and battery power, interrupting her work.

## Symptoms & Initial Observation
* Under **Settings > System > Power & battery > Screen timeout** on `Client-01`, **Turn my screen off after** was set to **1 minute** for both **Plugged in** and **On battery**.
* Ticket `#869881` (`Screen turns off too quickly on Client-0`) was submitted in osTicket on `12/6/26` at `9:09 PM`.

## Root Cause & Resolution Steps
1. Reviewed the ticket in osTicket and transferred it to **IT Support** (`12/6/26` at `9:11 PM`).
2. Checked the screen timeout configuration on `Client-01` under **System > Power & battery > Screen timeout** for `pooja.mehta@corp.local`.
3. Updated **Turn my screen off after** from `1 minute` to **15 minutes** for both **Plugged in** and **On battery**.
4. Posted an internal note documenting the timeout update and display verification, sent a customer reply confirming the 15-minute setting on `Client-01`, and closed the ticket as **Resolved** (`12/6/26` at `9:12 PM`).

## Verification
* Confirmed **Plugged in** and **On battery** screen timeout values were both set to **15 minutes** in Windows Settings.
* Confirmed Ticket `#869881` status was set to **Resolved** under **IT Support** and closed by `anshul shrivastava`.

## Evidence & Screenshots
* [01-client01-display-timeout-issu.png](../screenshots/troubleshooting/ticket-03/01-client01-display-timeout-issu.png)
* [02-osticket-ticket03-submitted..png](../screenshots/troubleshooting/ticket-03/02-osticket-ticket03-submitted..png)
* [03-client01-display-timeout-fixed.png](../screenshots/troubleshooting/ticket-03/03-client01-display-timeout-fixed.png)
* [04-osticket-ticket03-notes-and-closed.png](../screenshots/troubleshooting/ticket-03/04-osticket-ticket03-notes-and-closed.png)
```[cite: 10, 11, 12, 13]

