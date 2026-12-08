# ZHelm Project Startup

## 1. Read project policy

Read root [AGENTS.md](../AGENTS.md), canonical [ZEAZ policy](https://github.com/cvsz/zeaz/blob/main/zeaz.md), and [safety case](SAFETY-CASE.md).

## 2. Establish project baseline

Review repository identity, inherited license/attribution, CODEOWNERS, branch governance, CI workflows, security reporting, and existing ZEAZ tools. Do not overwrite inherited controls without a scoped reviewed change.

## 3. Validate repository and CAD baseline

```bash
python3 scripts/validate_repo.py
python3 -m unittest discover -s tests -v
python3 scripts/validate_cad.py
bash scripts/render_cad.sh
```

The renderer requires OpenSCAD and writes disposable concept previews under the system temporary directory by default. It generates ten outputs: assembled/exploded STL and PNG files plus six orthographic SVGs, together with a SHA-256 manifest. CI retains a commit-specific artifact for seven days. The 2026-12-08 merge revision and artifact are recorded in [Final-Report.md](../Final-Report.md). These checks do not validate fit, manufacturing geometry, electronics, firmware, companion behavior, or physical safety.

## 4. Continue industrial design

Review the assembled/exploded concept and six orthographic projections. Establish a measured headform and fit envelope, visibility/ventilation requirements, and revisioned module interfaces before replacing visualization assumptions with engineering dimensions. Record asset provenance.

## 5. Prototype safely

Evaluate passive/unpowered fit and manual removal first. Powered movement is not represented in the current CAD source and must not be added without a reviewed mechanical/electrical design. Any later powered mechanism is developed on an unoccupied fixture first. Keep manual release and motor isolation independent of software and power. Human-worn powered operation remains BLOCKED pending independent review and explicit approval.

## 6. Implement electronics/software

Select components, battery, charging, firmware framework, and companion transport through reviewed decisions. Add stack-specific tests and supply-chain controls. Keep AI and companion software supervisory only.

## 7. Release evidence

Use [test plan](TEST-PLAN.md), [manufacturing requirements](MANUFACTURING.md), [assembly](ASSEMBLY.md), and [maintenance](MAINTENANCE.md). Record exact revisions and residual risks. Do not claim protective performance or production readiness without authoritative evidence.
