# Ticket 05 — `#313974`: DNS Resolution Failure on Workstation (Amit Sharma)

* **Status:** Resolved
* **Priority:** Normal
* **Department:** IT Support
* **Closed By:** anshul shrivastava
* **Requester:** Amit Sharma (`amit.sharma@example.com`, Finance)
* **Workstation:** `Client-01`
* **Help Topic:** Report a Problem

## Summary
Amit Sharma (Finance) had network connectivity on his workstation but could not open websites by domain name because `Client-01` had a static non-routable DNS server (`192.0.2.1`) configured.

## Symptoms & Initial Observation
* Running `nslookup example.com` on `Client-01` queried `192.0.2.1` (`Server: UnKnown`) and returned `*** UnKnown can't find example.com: No response from server`.
* Ticket `#313974` (`DNS resolution failure on workstation`) was created in osTicket on `12/6/26` at `10:45 PM`.

## Root Cause & Resolution Steps
1. Reviewed the ticket in osTicket and transferred it to **IT Support** (`12/6/26` at `11:31 PM`).
2. Identified a static non-routable DNS server (`192.0.2.1`) configured on `Client-01` and restored automatic DNS assignment.
3. Ran `ipconfig /flushdns` to clear the local DNS Resolver Cache and ran `nslookup example.com` (`Server: dns.google`, `Address: 8.8.8.8`) to confirm domain name resolution succeeded.
4. Posted an internal note documenting the `192.0.2.1` finding, DNS fix, cache flush, and verification; sent a customer reply to Amit; and closed the ticket as **Resolved** (`12/6/26` at `11:33 PM`).

## Verification
* Confirmed `nslookup example.com` resolved `example.com` (`104.20.23.154`, `172.66.147.243`, and `2606:4700:83b5:72db:f2a6:0:ef6b:ff98`) via `8.8.8.8` (`dns.google`) after flushing the DNS cache.
* Confirmed Ticket `#313974` status was set to **Resolved** under **IT Support** and closed by `anshul shrivastava`.

## Evidence & Screenshots
* [01-client01-dns-failure.png](../screenshots/troubleshooting/ticket-05/01-client01-dns-failure.png)
* [02-osticket-ticket05-submitted.png](../screenshots/troubleshooting/ticket-05/02-osticket-ticket05-submitted.png)
* [03-client01-dns-restored.png](../screenshots/troubleshooting/ticket-05/03-client01-dns-restored.png)
* [04-osticket-ticket05-notes-and-closed.png](../screenshots/troubleshooting/ticket-05/04-osticket-ticket05-notes-and-closed.png)
```[cite: 17, 18, 19, 20]