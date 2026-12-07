# Ticket 09 — `#141677`: Password Reset Request (Rahul Mishra)

* **Status:** Resolved
* **Priority:** Normal
* **Department:** IT Support
* **Closed By:** anshul shrivastava
* **Requester:** Rahul Mishra (`rahul.mishra@example.com`, Domain Account: `rahul.mishra@corp.local`, `Sales` OU)
* **Workstation:** `Client-01`
* **Domain Controller:** `DC01-WinServer2022` (`corp.local`)
* **Help Topic:** Report a Problem

## Summary
Rahul Mishra (`Sales`) could not sign in to `Client-01` because he forgot his domain password and requested an Active Directory password reset.

## Symptoms & Initial Observation
* Windows logon on `Client-01` for `Rahul mishra` displayed: `"The password is incorrect. Try again."`
* Ticket `#141677` (`Password reset request`) was created in osTicket on `12/7/26` at `8:24 PM`.

## Root Cause & Resolution Steps
1. Reviewed the ticket in osTicket, transferred it to **IT Support**, and claimed it under `anshul shrivastava` (`12/7/26` at `8:27 PM` – `8:28 PM`).
2. Opened **Active Directory Users and Computers** (`dsa.msc`) on `DC01-WinServer2022` under `corp.local` -> `Sales` OU, located `Rahul mishra`, and confirmed the account was enabled and not locked out.
3. Reset the domain password to a compliant temporary password with **User must change password at next logon** enforced (`"The password for Rahul mishra has been changed."`) and verified sign-in and password change on `Client-01`.
4. Posted an internal note documenting the identity check, password reset, and logon verification; sent a customer reply to Rahul; and closed the ticket as **Resolved** (`12/7/26` at `8:28 PM`).

## Verification
* Confirmed Active Directory Domain Services displayed `"The password for Rahul mishra has been changed."` under `corp.local\Sales`.
* Confirmed Ticket `#141677` status was set to **Resolved** under **IT Support** and closed by `anshul shrivastava`.

## Evidence & Screenshots
* [01-client01-login-password-failed.png](../screenshots/troubleshooting/ticket-09/01-client01-login-password-failed.png)
* [02-osticket-ticket09-submitted.png](../screenshots/troubleshooting/ticket-09/02-osticket-ticket09-submitted.png)
* [03-dc01-aduc-password-reset-done.png](../screenshots/troubleshooting/ticket-09/03-dc01-aduc-password-reset-done.png)
* [04-osticket-ticket09-notes-and-closed.png](../screenshots/troubleshooting/ticket-09/04-osticket-ticket09-notes-and-closed.png)
```[cite: 33, 34, 35, 36]