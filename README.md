# OSS Audit — Git
### Open Source Software Capstone Project

| Field | Details |
|-------|---------|
| **Student Name** | [Your Name] |
| **Registration Number** | [Your Reg No] |
| **Course** | Open Source Software (NGMC) |
| **Chosen Software** | **Git** — Distributed Version Control System |
| **License** | GPL v2 (GNU General Public License, Version 2) |
| **Repository** | https://github.com/git/git |

---

## About This Project

This repository is the practical deliverable for the **Open Source Audit** capstone project. The audit examines **Git** — the distributed version control system created by Linus Torvalds in 2005. The project covers Git's origin story, license analysis, Linux footprint, FOSS ecosystem mapping, and a comparison against proprietary alternatives.

The five shell scripts below demonstrate practical Linux command-line skills and are directly tied to concepts from Units 1–5 of the course.

---

## Repository Structure

```
oss-audit-[rollnumber]/
├── README.md                          ← This file
├── scripts/
│   ├── script1_system_identity.sh     ← System Identity Report
│   ├── script2_package_inspector.sh   ← FOSS Package Inspector
│   ├── script3_disk_permission_auditor.sh ← Disk & Permission Auditor
│   ├── script4_log_analyzer.sh        ← Log File Analyzer
│   └── script5_manifesto_generator.sh ← Open Source Manifesto Generator
└── report/
    └── OSS_Audit_Report_Git.pdf       ← Full project report (12–16 pages)
```

---

## Shell Scripts — Descriptions

### Script 1 — System Identity Report
**File:** `scripts/script1_system_identity.sh`

Displays a formatted welcome screen with live system information: Linux distribution name, kernel version, logged-in user, home directory, system uptime, and current date/time. Also identifies the OS license (GPL v2) and checks whether Git is installed.

**Concepts used:** Variables, `echo`, command substitution (`$()`), basic output formatting, `uname`, `whoami`, `uptime`, `date`.

---

### Script 2 — FOSS Package Inspector
**File:** `scripts/script2_package_inspector.sh`

Checks whether Git is installed on the system, retrieves its version and license metadata using `dpkg` or `rpm`, and uses a `case` statement to print a philosophy note about each recognised open-source package.

**Concepts used:** `if-then-else`, `case` statement, `dpkg -s` / `rpm -qi`, pipe with `grep`, `command -v`.

---

### Script 3 — Disk and Permission Auditor
**File:** `scripts/script3_disk_permission_auditor.sh`

Uses a `for` loop to iterate over six key system directories (`/etc`, `/var/log`, `/home`, `/usr/bin`, `/tmp`, `/usr/share/doc`). Reports permissions, ownership, and disk usage for each. A second section specifically checks for Git's configuration files and install paths.

**Concepts used:** `for` loop, arrays, `ls -ld`, `du -sh`, `awk`, `cut`, directory existence check (`[ -d ]`).

---

### Script 4 — Log File Analyzer
**File:** `scripts/script4_log_analyzer.sh`

Accepts a log file path and optional keyword as command-line arguments (`$1`, `$2`). Reads the file line by line using a `while read` loop, counts lines matching the keyword (case-insensitive), prints a percentage summary, and displays the last 5 matching lines. Includes a do-while style retry loop for empty files.

**Concepts used:** `while IFS= read -r`, `if-then`, counter variables, `$1`/`$2` arguments, `grep -iq`, `tail`, `wc -l`.

**Usage:**
```bash
./script4_log_analyzer.sh /var/log/syslog error
./script4_log_analyzer.sh /var/log/dpkg.log warning
```

---

### Script 5 — Open Source Manifesto Generator
**File:** `scripts/script5_manifesto_generator.sh`

Asks the user three interactive questions using `read -p`, then composes a personalised open-source philosophy statement by concatenating their answers into a multi-paragraph manifesto. Saves the output to `manifesto_<username>.txt` and displays it on screen. Includes a demonstration of the alias concept via a shell function.

**Concepts used:** `read` for user input, string concatenation, file output (`>` and `>>`), `date` command, alias concept (demonstrated via function), `cat`.

---

## How to Run the Scripts on Linux

### Prerequisites
- A Linux system (Ubuntu, Debian, Fedora, RHEL, Arch, or any major distribution)
- Bash shell (pre-installed on all Linux systems)
- Git installed (`sudo apt install git` on Debian/Ubuntu)

### Step 1 — Clone the repository
```bash
git clone https://github.com/[your-username]/oss-audit-[rollnumber].git
cd oss-audit-[rollnumber]
```

### Step 2 — Make scripts executable
```bash
chmod +x scripts/*.sh
```

### Step 3 — Run individual scripts

```bash
# Script 1: System Identity Report
bash scripts/script1_system_identity.sh

# Script 2: FOSS Package Inspector
bash scripts/script2_package_inspector.sh

# Script 3: Disk and Permission Auditor
bash scripts/script3_disk_permission_auditor.sh

# Script 4: Log File Analyzer (pass a log file and optional keyword)
bash scripts/script4_log_analyzer.sh /var/log/syslog error
# Or use a sample log file
bash scripts/script4_log_analyzer.sh /var/log/dpkg.log warning

# Script 5: Open Source Manifesto Generator (interactive)
bash scripts/script5_manifesto_generator.sh
```

### Dependencies
| Script | External Commands Required |
|--------|---------------------------|
| Script 1 | `uname`, `whoami`, `uptime`, `date`, `git` |
| Script 2 | `git`, `dpkg` (Debian) or `rpm` (RHEL) |
| Script 3 | `ls`, `du`, `awk`, `cut`, `git` |
| Script 4 | `grep`, `wc`, `tail` |
| Script 5 | `date`, `whoami`, `cat` |

All of the above are standard GNU/Linux utilities available on every major distribution. No external packages need to be installed beyond Git itself.

---

## Chosen Software — Why Git?

Git was chosen because it is the single most widely used version control system in the world, and its origin story is one of the most compelling in open-source history. Linus Torvalds created Git in April 2005 after the Linux kernel project lost access to BitKeeper — a proprietary tool it had been using under a free-of-charge licence. When that licence was revoked, Torvalds wrote Git in a matter of weeks, releasing it under GPL v2. Within months, the Linux kernel project had migrated entirely to Git.

Today, Git underlies GitHub, GitLab, Bitbucket, and virtually every modern software development workflow. It is living proof that open-source tools built in response to proprietary failure can not only match but dramatically outperform their commercial predecessors.

---

*Submitted as part of the Open Source Software (OSS NGMC) Capstone Project.*
