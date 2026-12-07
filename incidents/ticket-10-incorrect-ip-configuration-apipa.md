# Ticket 10 — `#247948`: Incorrect IP Configuration (APIPA Address)

* **Status:** Resolved
* **Priority:** Normal
* **Department:** IT Support
* **Closed By:** anshul shrivastava
* **Requester:** Rahul Mishra (`rahul.mishra@example.com`, Domain Account: `rahul.mishra@corp.local`, `Sales` OU; ticket prompt notes Neha's workstation APIPA scenario)
* **Workstation:** `Client-01`
* **Network Adapter:** `Ethernet 2`
* **Help Topic:** Report a Problem

## Summary
A workstation on `Client-01` had an APIPA IPv4 address (`169.254.45.12`, subnet mask `255.255.0.0`) on `Ethernet 2` instead of a valid DHCP network address, disrupting network and internet connectivity.

## Symptoms & Initial Observation
* Command Prompt output on `Client-01` (`ipconfig /all`) showed `Ethernet adapter Ethernet 2` configured with IPv4 Address `169.254.45.12(Preferred)` and Subnet Mask `255.255.0.0`.
* Ticket `#247948` (`Incorrect IP configuration`) was created in osTicket on `12/7/26` at `9:16 PM`.

## Root Cause & Resolution Steps
1. Reviewed the ticket in osTicket, transferred it to **IT Support**, and claimed it under `anshul shrivastava` (`12/7/26` at `9:22 PM`).
2. Checked adapter IP configuration on `Client-01` and confirmed `Ethernet 2` had an APIPA address (`169.254.45.12` / `255.255.0.0`) rather than a valid DHCP lease.
3. Re-enabled automatic DHCP addressing and DNS (`netsh interface ip set ... source=dhcp`), released and renewed the DHCP lease (`ipconfig /release` and `ipconfig /renew`), and tested external connectivity with `ping -n 3 8.8.8.8`.
4. Posted an internal note documenting the `Ethernet 2` APIPA finding, DHCP restoration, and connectivity test; sent a customer reply; and closed the ticket as **Resolved** (`12/7/26` at `9:23 PM`).

## Verification
* Confirmed `Ethernet adapter Ethernet 2` obtained IPv4 Address `10.0.3.15` (Subnet Mask `255.255.255.0`, Default Gateway `10.0.3.2`) and `ping -n 3 8.8.8.8` succeeded with `0%` packet loss (`3` sent, `3` received, average `20ms`).
* Confirmed Ticket `#247948` status was set to **Resolved** under **IT Support** and closed by `anshul shrivastava`.

## Evidence & Screenshots
* [01-client01-apipa-ipconfig.png](../screenshots/troubleshooting/ticket-10/01-client01-apipa-ipconfig.png)
* [02-osticket-ticket10-submitted.png](../screenshots/troubleshooting/ticket-10/02-osticket-ticket10-submitted.png)
* [03-client01-dhcp-renewed-working.png](../screenshots/troubleshooting/ticket-10/03-client01-dhcp-renewed-working.png)
* [04-osticket-ticket10-notes-and-closed.png](../screenshots/troubleshooting/ticket-10/04-osticket-ticket10-notes-and-closed.png)
```[cite: 33, 34, 35, 36]