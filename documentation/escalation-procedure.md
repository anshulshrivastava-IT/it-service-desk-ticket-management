# Escalation Procedure

## Overview
This document defines when and how an **IT Support Agent** (Tier 1 / L1 support) escalates a ticket to higher-tier technical support (Tier 2 / L2 or specialized administrators) in the **osTicket** (`v1.18.4`) IT Service Desk workflow. Clear escalation boundaries prevent L1 agents from getting stuck on high-risk or out-of-scope changes while keeping ticket resolution fast and well-documented.

## L1 Support vs. L2 Support

| Aspect | L1 Support (IT Support Agent) | L2 Support (Higher-Tier / Specialist) |
| :--- | :--- | :--- |
| **Primary Focus** | Initial triage, standard troubleshooting, user guidance, routine requests, and basic configuration checks | Deep root-cause investigation, infrastructure/domain changes, complex policy/permission fixes, and multi-system incidents |
| **Access & Permissions** | Standard service desk agent access and routine diagnostic/support tasks (least privilege) | Elevated administrative, server, domain, database, or network permissions as needed |
| **Typical Handling** | Structured checks (`ipconfig`, `ping`, `nslookup`), ticket updates, internal notes, and known fixes | Architectural/config changes, Group Policy/AD troubleshooting, service/server recovery, and non-standard defects |

## When L1 Support Should Escalate

### 1. Issues Beyond L1 Permissions or Expertise
- The fix requires privileged administrative actions, server-level changes, database/application config modifications, or deep domain/network expertise outside standard L1 authority.
- Attempting a workaround within L1 scope risks breaking service availability, security controls, or user access.

### 2. Unresolved Incidents or Stalled Diagnostics
- Standard triage, employee clarification, basic checks, and command-line diagnostics (`ipconfig`, `ping`, `nslookup`) do not reveal a clear L1 fix.
- The issue affects multiple users, a critical workflow, or an entire department and needs deeper investigation.

### 3. Policy, Security, or Access Exceptions
- A ticket involves sensitive permission changes, security restrictions, or policy behavior that should be reviewed or modified by authorized administrators rather than handled ad hoc.

## Required Information in an Escalation
Before handing a ticket off to L2, the L1 agent must record clear context in osTicket (such as an internal note) so L2 does not have to repeat basic discovery:
- **Ticket Summary & Impact:** Ticket ID/subject, affected employee and department (`HR`, `Finance`, or `Sales`), and business impact/priority.
- **Problem Statement & Symptoms:** Exact error messages, affected host/VM or service, and whether the issue is reproducible.
- **Troubleshooting Already Performed:** Questions asked, basic configuration checks completed, and exact commands run (`ipconfig /all`, `ping`, `nslookup`) with observed results.
- **Suspected Cause & Blocker:** What L1 identified so far and why escalation is needed (missing permissions, deeper system fault, or unresolved diagnostic).
- **Employee Communication Status:** Latest update shared with the employee and any temporary workaround currently in place.

## How to Communicate with the L2 Team
- **Log Internal Context First:** Add a structured internal note in osTicket with all required escalation details before transferring or reassigning the ticket.
- **Set Clear Expectations:** Clearly state what has already been verified and what specific action or investigation L2 is being asked to perform.
- **Keep the Employee Informed:** Reply to the employee that the ticket has been escalated for specialized investigation so they are not left wondering about delays.
- **Track Through Closure:** Monitor the escalated ticket's progress and assist with user follow-up or final verification once L2 completes the technical fix.

## Examples of Tickets Escalated from L1 to L2
- **VPN Hostname Resolution & Gateway Availability (Ticket 07 — `#428214`):** Rahul Mishra (`Sales`) could not connect to `CORP-VPN` on `Client-01` because `vpn.corp.local` did not resolve. After verifying external reachability (`ping -n 3 8.8.8.8` with `0%` loss), flushing DNS cache, and confirming `nslookup vpn.corp.local` returned `Non-existent domain` with no active VPN gateway endpoint in the lab, L1 raised priority to **High**, documented findings in an internal note, notified Rahul, and escalated to L2 Network & Infrastructure.
- **Group Policy / Restriction Behavior (`Test-Sales-Restriction`):** A Sales user reports unexpected restriction behavior on a workstation in `Sales` OU. L1 verifies basic user/session details and `ipconfig` / `ping` / `nslookup` connectivity, then escalates to L2 to inspect Group Policy application and `Test-Sales-Restriction` settings on `DC01-WinServer2022` (`DC-01`).
- **Shared Network Drive Mapping (`Map-CorpShare-Drive`):** A user in the lab environment cannot access or map a shared drive expected via `Map-CorpShare-Drive` (`IT` OU). After confirming basic network reachability and DNS resolution to `corp.local`, L1 escalates to L2 to investigate GPO mapping, share permissions, or domain trust/policy state.
- **Account Lockout or Domain Authentication Faults:** A `corp.local` account repeatedly locks out or fails domain authentication despite basic password/session checks. L1 gathers timestamps, client details, and basic connectivity checks, then escalates to L2 for Active Directory lockout/event investigation on `DC01-WinServer2022` (`DC-01`).
- **Service Desk / Web Stack Outage:** Users cannot reach `http://localhost/osticket/` or experience backend/database errors beyond a basic service restart check. L1 documents symptoms and basic service/network checks and escalates to L2/administrator level for Apache, PHP `8.2.12`, or MySQL `8.0.45` (`osticket` database) investigation.

## Escalation Verification Requirements
Before completing an escalation handoff in osTicket, verify that:
- The issue has been confirmed to fall outside L1 permissions, scope, or standard troubleshooting.
- Symptoms, user/department context, and basic diagnostic results (`ipconfig`, `ping`, `nslookup`) are recorded in an internal note.
- The specific action or investigation required from L2 is clearly stated.
- The employee has been notified via ticket reply that their request has been escalated.