# Ticket 07 — `#428214`: VPN Connection Failure (`CORP-VPN`) (Rahul Mishra)

* **Status:** Open (Escalated to L2 Network & Infrastructure)
* **Priority:** High
* **Department:** IT Support
* **Assigned To:** anshul shrivastava
* **Requester:** Rahul Mishra (`rahul.mishra@example.com`, Domain Account: `rahul.mishra@corp.local`, `Sales` OU)
* **Workstation:** `Client-01`
* **VPN Profile / Target:** `CORP-VPN` / `vpn.corp.local`
* **Help Topic:** Report a Problem

## Summary
Rahul Mishra (`Sales`) could not establish a VPN connection (`CORP-VPN`) from `Client-01` to reach company resources because the remote access server hostname (`vpn.corp.local`) failed to resolve in DNS.

## Symptoms & Initial Observation
* Attempting to connect to `CORP-VPN` under **Settings > Network & internet > VPN** on `Client-01` failed with: `"Can't connect to CORP-VPN — The remote connection was not made because the name of the remote access server did not resolve."`
* Ticket `#428214` (`VPN connection failure`) was created in osTicket on `12/7/26` at `7:45 PM`.

## Root Cause & Resolution Steps
1. Reviewed the ticket in osTicket, transferred it to **IT Support**, claimed it under `anshul shrivastava`, and raised priority from **Normal** to **High** (`12/7/26` at `7:55 PM`).
2. Checked network configuration on `Client-01` (`Default Gateway` including `10.0.3.2`, `DHCP Server: 10.0.3.2`, `DNS Servers: 192.168.1.1`) and confirmed external network reachability via `ping -n 3 8.8.8.8` (`3` sent, `3` received, `0%` loss, average `12ms`).
3. Tested name resolution using `nslookup vpn.corp.local` and `nslookup corp.local` against `8.8.8.8` (`dns.google`), both returning `Non-existent domain`, and flushed the local DNS resolver cache.
4. Confirmed `Client-01` internet access was healthy while no active VPN gateway endpoint or DNS A-record for `vpn.corp.local` was available in the lab environment.
5. Posted an internal triage note, replied to Rahul explaining the DNS resolution issue and escalation, and kept the ticket **Open** for L2 Network & Infrastructure verification of the VPN gateway DNS record and remote access server availability (`12/7/26` at `7:56 PM`).

## Verification
* Confirmed external reachability (`ping -n 3 8.8.8.8` with `0%` packet loss) while `nslookup vpn.corp.local` returned `Non-existent domain`.
* Confirmed Ticket `#428214` remained **Open** with **Priority: High**, **Assigned To: anshul shrivastava**, and triage/escalation details recorded (`12/7/26` at `7:56 PM`).

## Evidence & Screenshots
* [01-client01-vpn-error-or-network-diag.png](../screenshots/troubleshooting/ticket-07/01-client01-vpn-error-or-network-diag.png)
* [02-osticket-ticket07-submitted.png](../screenshots/troubleshooting/ticket-07/02-osticket-ticket07-submitted.png)
* [03-client01-network-triage-checked.png](../screenshots/troubleshooting/ticket-07/03-client01-network-triage-checked.png)
* [04-osticket-ticket07-notes-and-escalated.png](../screenshots/troubleshooting/ticket-07/04-osticket-ticket07-notes-and-escalated.png)
```[cite: 25, 26, 27, 28]