# Ticket Lifecycle

## Overview
This document defines the end-to-end lifecycle of a support ticket in the **osTicket** (`v1.18.4`) IT Service Desk system. It covers how a request enters the queue, gets prioritized and investigated, moves through updates and internal notes, and reaches resolution, escalation, or closure.

## Ticket Stages

### 1. Ticket Submission
- An employee (End User) in **HR**, **Finance**, or **Sales** submits a support request through the osTicket user portal (including guest submissions where applicable).
- The submission captures core details such as requester identity, department/category, subject, and a clear description of the issue or request.
- The ticket enters the service desk queue in an initial open/new state ready for triage.

### 2. Priority Assignment
- The ticket is assigned a priority level based on urgency and business/operational impact (such as **Normal** for standard requests/incidents, or raised to **High** when triage warrants—as in Ticket 07, `#428214`).
- Higher-impact issues—such as work-blocking access failures or time-sensitive operational problems—are prioritized ahead of routine requests.

### 3. Investigation & Triage
- An **IT Support Agent** (or **Administrator** during setup/oversight) picks up or is assigned the ticket (in several early tickets, osTicket showed assignment to `Rohan Sharma` while `anshul shrivastava` carried out the investigation and updates).
- The agent reviews the problem description, checks relevant context (such as `Client-01` or `DC01-WinServer2022` `corp.local` Active Directory details when applicable—noting that some workstation checks/captures were taken from an existing logged-in session such as `pooja.mehta` or `rahul.mishra`), and asks clarifying questions if needed.

### 4. Communication with the Employee
- The agent posts clear, plain-language replies to the employee to confirm understanding, ask diagnostic questions, share interim workarounds, or confirm next steps.
- Thread replies keep both the employee and support staff aligned on what has been tried and what is still needed.

### 5. Internal Notes
- Agents use **internal notes** for team-only context that should not be sent directly to the end user.
- Typical internal notes record diagnostic findings, command outputs, configuration checks, ownership handoffs, or reasons for holding or escalating a ticket.

### 6. Resolution or Escalation
- **Resolution:** Once the root cause is fixed or the request is fulfilled and verified with the user, the agent documents the resolution and moves the ticket toward resolved/closed status.
- **Escalation:** If the issue requires higher-tier technical depth, elevated permissions, or specialized system changes beyond L1 scope, the agent escalates the ticket following `escalation-procedure.md` while recording full handoff context.

### 7. Ticket Closure
- After confirmation that the issue is resolved (or no further action is required), the ticket is marked **Resolved** / **Closed** (with `anshul shrivastava` closing the resolved tickets in this lab run) so active queues stay accurate and reporting reflects completed work.

## Lifecycle Summary Table
| Stage | Primary Actor | Key Action | Outcome |
| :--- | :--- | :--- | :--- |
| **1. Submission** | Employee (End User) | Submits ticket via osTicket portal | Ticket created in queue |
| **2. Priority** | IT Support Agent / Triage | Sets priority based on impact & urgency | Queue order established |
| **3. Investigation** | IT Support Agent | Reviews details, gathers facts, checks systems | Diagnostic path defined |
| **4. User Updates** | IT Support Agent | Replies to employee & requests info/testing | Two-way progress tracked |
| **5. Internal Notes** | IT Support Agent | Logs private notes, checks, and findings | Team context preserved |
| **6. Resolve / Escalate** | IT Support Agent (or L2/Admin) | Applies fix/verification or escalates | Issue resolved or handed off |
| **7. Closure** | IT Support Agent / System | Finalizes and closes completed ticket | Ticket moved to closed state |

## Scope & Governance
- **Applies To:** All end-user requests submitted across **HR**, **Finance**, and **Sales** and handled by **IT Support** in osTicket `v1.18.4`.
- **Supporting Procedures:** Executed in conjunction with `troubleshooting-methodology.md` (investigation and diagnostics) and `escalation-procedure.md` (L1-to-L2 handoffs).