# ZHelm Project Startup

## 1. Read project policy
Read root [AGENTS.md](../AGENTS.md), canonical [ZEAZ policy](https://github.com/cvsz/zeaz/blob/main/zeaz.md), and [safety case](SAFETY-CASE.md).

## 2. Establish project baseline
Review the repository identity, inherited license/attribution, CODEOWNERS, branch governance, CI workflows, security reporting, and existing ZEAZ tools. Do not overwrite inherited controls without a scoped reviewed change.

## 3. Validate inherited repository tooling
```bash
python3 scripts/validate_repo.py
python3 -m unittest discover -s tests -v
```
These checks do not validate physical design, CAD, electronics, firmware, companion software, or wearable safety.

## 4. Begin design work
Complete requirements traceability and risk register. Produce original concept views and asset provenance. Select CAD tool and mechanical architecture through ADRs before creating authoritative CAD.

## 5. Prototype safely
Build passive/unpowered fit and removal prototypes first. Develop powered movement only on an unoccupied fixture. Keep manual release and motor isolation independent of software and power. Human-worn powered operation remains blocked pending independent review and explicit approval.

## 6. Implement electronics/software
Select components, battery, charging, firmware framework, and companion transport through reviewed decisions. Add stack-specific tests and supply-chain controls. Keep AI and companion software supervisory only.

## 7. Release evidence
Use [test plan](TEST-PLAN.md), [manufacturing requirements](MANUFACTURING.md), [assembly](ASSEMBLY.md), and [maintenance](MAINTENANCE.md). Record exact revisions and residual risks. Do not claim protective performance or production readiness without authoritative evidence.
