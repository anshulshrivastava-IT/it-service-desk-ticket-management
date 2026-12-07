# Ticket 01 — `#774565`: Account Lockout (Pooja Mehta)

* **Status:** Resolved
* **Priority:** High
* **Department:** IT Support
* **Closed By:** anshul shrivastava
* **Requester:** Pooja Mehta (`pooja.mehta@example.com`, Domain Account: `pooja.mehta` / `CORP\pooja.mehta`, `HR` OU)
* **Workstation:** `Client-01`
* **Domain Controller:** `DC-01` (`corp.local`)
* **Help Topic:** Report a Problem / Access Issue

## Summary
Pooja Mehta was unable to log in to her Windows domain account (`pooja.mehta`) on `Client-01` after repeated failed sign-in attempts caused an account lockout.

## Symptoms & Initial Observation
* Windows logon on `Client-01` displayed: `"The referenced account is currently locked out and may not be logged on to."`
* Ticket `#774565` (`Account lockout - Unable to log in to Windows work`) was opened in osTicket on `12/6/26` at `7:17 PM`.

## Root Cause & Resolution Steps
1. Verified the user's account lockout report in osTicket and transferred the ticket to **IT Support** (`12/6/26` at `7:24 PM`).
2. Opened **Active Directory Users and Computers** on `DC-01` under `corp.local` -> `HR` OU and inspected `pooja mehta` properties (`pooja.mehta@corp.local`).
3. Cleared/unlocked the account lockout in ADUC and verified account properties.
4. Posted an internal note documenting the verification and unlock on `DC-01`, sent a customer reply informing Pooja that her `corp.local` domain account was unlocked, and closed the ticket as **Resolved** (`12/6/26` at `7:42 PM`).

## Verification
* Confirmed `pooja mehta` account properties in ADUC under `corp.local\HR` were updated.
* Confirmed Ticket `#774565` status changed to **Resolved** with **Closed By: anshul shrivastava** and **Department: IT Support**.

## Evidence & Screenshots
* [01-client01-account-locked-out.png](../screenshots/troubleshooting/ticket-01/01-client01-account-locked-out.png)
* [02-osticket-ticket01-submitted.png](../screenshots/troubleshooting/ticket-01/02-osticket-ticket01-submitted.png)
* [03-aduc-pooja-account-locked-and-unlocked.png](../screenshots/troubleshooting/ticket-01/03-aduc-pooja-account-locked-and-unlocked.png)
* [04-osticket-ticket01-notes-and-closed.png](../screenshots/troubleshooting/ticket-01/04-osticket-ticket01-notes-and-closed.png)
```[cite: 4, 5, 6]


