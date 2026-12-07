# Ticket 02 — `#639380`: Shared Folder Access Denied (`\\DC01-WinServer2022\CorpShare\HR`)

* **Status:** Resolved
* **Priority:** High
* **Department:** IT Support
* **Closed By:** anshul shrivastava
* **Requester:** Pooja Mehta (`pooja.mehta@example.com`, Domain Account: `pooja.mehta`, `HR` OU)
* **Workstation:** `Client-01`
* **Shared Path:** `\\DC01-WinServer2022\CorpShare\HR` (`\\DC-01\CorpShare\HR`)
* **Domain Controller:** `DC-01` (`corp.local`)
* **Help Topic:** Report a Problem / Access Issue

## Summary
Pooja Mehta received an Access Denied error when attempting to open the `HR` subfolder inside `CorpShare` from `Client-01` using her domain account (`pooja.mehta`).

## Symptoms & Initial Observation
* File Explorer on `Client-01` displayed a Network Error dialog: `"Windows cannot access \\DC-01\CorpShare\HR. You do not have permission to access \\DC-01\CorpShare\HR. Contact your network administrator to request access."`
* Ticket `#639380` (`Access denied when opening CorpShare\HR folder`) was created in osTicket on `12/6/26` at `8:03 PM`.

## Root Cause & Resolution Steps
1. Reviewed the ticket in osTicket and transferred it to **IT Support** (`12/6/26` at `8:13 PM`).
2. Checked Active Directory Users and Computers under `corp.local` -> `HR` OU on `DC-01` and confirmed `pooja.mehta` was missing from the `GRP-HR` security group.
3. Added `pooja mehta` (`pooja.mehta`) as a member of `GRP-HR` (alongside `Neha gupta`).
4. Posted an internal note documenting the group membership fix and access check, replied instructing Pooja to sign out and back in to `Client-01` before retrying `\\DC01-WinServer2022\CorpShare\HR`, and set the ticket status to **Resolved** (`12/6/26` at `8:14 PM`).

## Verification
* Confirmed `pooja mehta` is listed under `GRP-HR` Members in Active Directory Users and Computers.
* Confirmed Ticket `#639380` is marked **Resolved** under **IT Support** and closed by `anshul shrivastava`.

## Evidence & Screenshots
* [01-client01-shared-folder-access-denied.png](../screenshots/troubleshooting/ticket-02/01-client01-shared-folder-access-denied.png)
* [02-osticket-ticket02-submitted.png](../screenshots/troubleshooting/ticket-02/02-osticket-ticket02-submitted.png)
* [03-aduc-or-share-permissions-fixed.png](../screenshots/troubleshooting/ticket-02/03-aduc-or-share-permissions-fixed.png)
* [04-osticket-ticket02-notes-and-closed.png](../screenshots/troubleshooting/ticket-02/04-osticket-ticket02-notes-and-closed.png)
```[cite: 7, 8, 9, 10]

