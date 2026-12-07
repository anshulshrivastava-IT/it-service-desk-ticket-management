# User and Agent Configuration

## Document Status
- **Implementation Status:** Implemented in osTicket v1.18.4 (Active Directory objects below are existing artifacts from Project 1).
- **Integration Scope:** Separate osTicket accounts and departments are used. No LDAP or Active Directory integration with osTicket is configured.

## 1. Existing Active Directory Environment (Project 1)
Project 2 reuses the existing Windows Server 2022 and Windows 11 Active Directory lab created in Project 1. These Organizational Units (OUs), users, security groups, and Group Policy Objects (GPOs) already exist and are **not** recreated for Project 2.

### Domain & Infrastructure Details
| Component | Configuration |
| :--- | :--- |
| **Domain** | `corp.local` |
| **NetBIOS Name** | `CORP` |
| **Domain Controller** | `DC-01` |
| **FQDN** | `DC-01.corp.local` |
| **Domain Controller IP** | `192.168.10.10` |
| **Primary DNS** | `192.168.10.10` |
| **Domain Functional Level** | Windows Server 2016 |

### Existing Organizational Units, Objects, and Policies
- **`OU=Sales`**
  - **Users:** `Rahul Mishra` (`rahul.mishra`), `Priya Verma` (`priya.verma`)
  - **Security Group:** `GRP-SALES` (Global, Security)
  - **GPO:** `Test-Sales-Restriction` (applied to `OU=Sales`)
- **`OU=HR`**
  - **Users:** `Pooja Mehta` (`pooja.mehta`), `Neha Gupta` (`neha.gupta`)
  - **Security Group:** `GRP-HR` (Global, Security)
- **`OU=IT`**
  - **Security Group:** `GRP-IT` (Global, Security)
  - **GPO:** `Map-CorpShare-Drive` (applied to `OU=IT`)

> **Note:** Active Directory on `DC01-WinServer2022` (`corp.local`) uses the `Sales`, `HR`, and `IT` OUs (the earlier `Finance` OU was removed).

---

## 2. Configured osTicket Accounts (Project 2)
Project 2 uses end-user entries in osTicket (including **Pooja Mehta**, **Amit Sharma**, **Rahul Mishra**, **Neha Gupta**, and **Priya Verma**), alongside agent/administrator handling in osTicket.

### Employee Accounts (End Users)
| osTicket User | Email Address | osTicket Department | AD Identity | Purpose & Ticket Execution Notes |
| :--- | :--- | :--- | :--- | :--- |
| **Pooja Mehta** | `pooja.mehta@example.com` | HR | `pooja.mehta` (`OU=HR`) | Submitted Tickets 01, 02, 03, and 11; her `Client-01` session was also used for some captures |
| **Amit Sharma** | `amit.sharma@example.com` | Finance | No AD account | Submitted Tickets 04, 05, and 06 (as Finance / Guest); workstation captures were taken on `Client-01` via an active session rather than a separate `amit.sharma` sign-in |
| **Rahul Mishra** | `rahul.mishra@example.com` | Sales | `rahul.mishra` (`OU=Sales`) | Submitted Tickets 07, 08, 09, and 10 (with Ticket 10's prompt referencing Neha's APIPA scenario) |
| **Neha Gupta** | `neha.gupta@example.com` | Operations | `neha.gupta` (`OU=HR`) | Listed in `OU=HR` in AD; her originally planned tickets were distributed across other users/scenarios (referenced in prompts for Tickets 10 and 12) |
| **Priya Verma** | `priya.verma@example.com` | Sales | `priya.verma` (`OU=Sales`) | Submitted Ticket 12 (`#666955` — 7-Zip installation; prompt referenced Neha's software request scenario) |

> **Note:** End-user entries use `@example.com` addresses in the offline XAMPP lab. **Amit Sharma** has no corresponding Active Directory account, **Neha Gupta** resides in `OU=HR` in AD while mapped to `Operations` in osTicket, and **Priya Verma** (`OU=Sales`) also submitted a ticket during execution.

### IT Support Agent Account
- **Configured Name:** Rohan Sharma
- **osTicket Username / Email:** `rohan.sharma` / `rohan.sharma@example.com`
- **Primary Department:** IT Support
- **osTicket Role:** IT Support Agent (non-administrator)
- **Responsibilities & Execution Note:** Listed as assignee on several early tickets (`#639380`, `#869881`, `#904704`, `#313974`, `#710601`), while `anshul shrivastava` carried out the hands-on investigation, internal notes, replies, and closures across the completed tickets.

### Administrator Account
- **Configured Name:** `anshul shrivastava`
- **osTicket Username:** `admin123`
- **osTicket Role:** Administrator
- **Responsibilities:** Manage the osTicket application, departments, agents, users, permissions, and system settings, and handle ticket investigation/resolution/closure in the lab runs.

## 2. Configured osTicket Accounts (Project 2)
Project 2 defines **6 total accounts** inside osTicket—four end-user employee accounts, one IT Support Agent account, and one Administrator account—created separately within osTicket.

### Employee Accounts (End Users)
| osTicket User | Email Address | osTicket Department | AD Identity | Purpose |
| :--- | :--- | :--- | :--- | :--- |
| **Pooja Mehta** | `pooja.mehta@example.com` | HR | `pooja.mehta` (`OU=HR`) | Submit technical support tickets through osTicket |
| **Amit Sharma** | `amit.sharma@example.com` | Finance | No AD account | Submit technical support tickets through osTicket |
| **Rahul Mishra** | `rahul.mishra@example.com` | Sales | `rahul.mishra` (`OU=Sales`) | Submit technical support tickets through osTicket |
| **Neha Gupta** | `neha.gupta@example.com` | Operations | `neha.gupta` (`OU=HR`) | Submit technical support tickets through osTicket |

> **Note:** End-user accounts are configured as `Guest` entries in the osTicket User Directory using `@example.com` placeholder addresses to satisfy osTicket email validation in the offline XAMPP lab. **Amit Sharma** has no corresponding Active Directory account, and **Neha Gupta** represents the Operations department in osTicket while residing in `OU=HR` in Active Directory.

### IT Support Agent Account
- **Configured Name:** Rohan Sharma
- **osTicket Username / Email:** `rohan.sharma` / `rohan.sharma@example.com`
- **Primary Department:** IT Support
- **Corresponding Existing AD Username:** `rohan.sharma` (mapped for consistency only; created separately in osTicket)
- **osTicket Role:** IT Support Agent (non-administrator)
- **Responsibilities:** Review, investigate, assign, update, troubleshoot, resolve, and escalate support tickets.

### Administrator Account
- **Configured Name:** `anshul shrivastava` (mapped to `ansh admin`)
- **osTicket Username:** `admin123`
- **Corresponding Existing AD Username:** `ansh.admin` (mapped for consistency only; created separately in osTicket)
- **osTicket Role:** Administrator
- **Responsibilities:** Manage the osTicket application, departments, agents, users, permissions, and system settings.

---

## 3. osTicket Departments
The following **5 project departments** are active inside osTicket (alongside built-in system defaults such as `Support (Default)` and `Maintenance`):

1. **HR**
2. **Finance**
3. **Sales**
4. **Operations**
5. **IT Support**

> **Note:** These are osTicket service desk departments, not Active Directory Organizational Units. **Finance** and **Operations** exist as osTicket departments even though they do not appear as OUs in the Project 1 Active Directory diagram.

---

## 4. Relationship Between Active Directory and osTicket
- **Distinct Responsibilities:** Active Directory (`corp.local`) manages Windows domain identities, Organizational Units, security groups, domain authentication, and Group Policy, whereas osTicket manages service desk users, departments, agents, and support tickets.
- **No Automatic Provisioning or Sync:** Creating a user in osTicket does **not** create an Active Directory user, and LDAP/AD integration is not configured in this initial setup.
- **Reusing AD for Troubleshooting Scenarios:** The existing `DC-01` and `Client-01` lab environment supports realistic Windows troubleshooting tickets—such as account lockouts, password resets, shared folder access issues (`Map-CorpShare-Drive`), and Group Policy behavior (`Test-Sales-Restriction`).

---

## 5. Security and Permissions
- **Account Separation:** Keep end-user (employee), support agent, and administrator accounts strictly separate.
- **Role-Based Access:** Assign role-based permissions aligned with each account's function.
- **Least Privilege for Agents:** Grant support agents only the minimum permissions needed to handle tickets rather than full administrative access.
- **Restricted Admin Usage:** Reserve administrator privileges for system, department, agent, user, and permission management tasks.
- **Password Hygiene & Secret Safety:** Use strong, unique passwords for each account and never commit passwords or sensitive credentials to GitHub.

---

## 6. Operational Guardrails & Maintenance Rules
- **No Unplanned Schema Changes:** Keep the core osTicket departments (`HR`, `Finance`, `Sales`, `Operations`, `IT Support`) and configured end-user/agent accounts stable during the ticket simulation unless a specific scenario requires a new test record.
- **Role & Privilege Boundaries:** Keep `Rohan Sharma` scoped to agent ticket handling under `IT Support` without administrative privileges, and reserve administrator access for system, department, agent, and user management.
- **AD & osTicket Boundary:** Treat Active Directory (`corp.local`) and osTicket as separate systems during simulation runs—verify AD attributes, group memberships, or GPOs in the Windows lab when troubleshooting, and record findings/actions in osTicket tickets rather than expecting automatic sync.
- **Documentation Sync on Structural Changes:** Update this document only when core accounts, departments, roles, or AD-to-osTicket mappings change—not for routine ticket creation, updates, or screenshot captures.
- **Credential & Repo Hygiene:** Never store real credentials, live SMTP secrets, or sensitive personal data in markdown files or screenshot filenames.