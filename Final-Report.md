# ZHelm Engineering Progress Report

Report date: 2026-12-08  
Repository: `cvsz/zhelm`  
Default branch: `main`

## Current repository state

PR [#6](https://github.com/cvsz/zhelm/pull/6) — `chore(cad): regenerate ZHelm previews and fix exploded view` — is **MERGED**.

- Base commit: `4418f7c5c4e607512cfd5f8fa22a1f2d15a74ae1`
- PR head: `56856d475af4ad184dd648b4ae566e84e8ff4dc8`
- Merge commit: `8da30bd158cb2ffdb14c7fb75c1a5d8d49ecbe6c`
- PR changed 16 files; 25 commits were recorded by GitHub.
- No deployment or physical prototype work is implied by this merge.

## Applied CAD changes

- Fixed exploded-view offset propagation by explicitly passing `explode_amount` through the faceplate, side-pod, rear-panel, and assembly modules.
- Added structural regression checks for nonzero explode offsets and module propagation.
- Expanded the renderer to generate ten outputs: two STL concept meshes, two shaded PNG previews, and six orthographic SVG views.
- Added a SHA-256 manifest containing the CAD source hash, OpenSCAD version, output sizes, and output checksums.
- Committed six orthographic SVG snapshots and the manifest; large PNG/STL exports remain in the commit-specific Actions artifact.
- Hardened headless display detection and retained shell/CI validation.

## Exact-revision verification

Merge commit: `8da30bd158cb2ffdb14c7fb75c1a5d8d49ecbe6c`

| Check | State | Evidence |
|---|---|---|
| `repository-baseline` | VERIFIED | [Actions run 47954543666](https://github.com/cvsz/zhelm/actions/runs/47954543666), completed successfully on merge commit |
| `Analyze GitHub Actions` (CodeQL workflow) | VERIFIED | [Actions run 47954543961](https://github.com/cvsz/zhelm/actions/runs/47954543961), completed successfully on merge commit |
| CAD validator and nine regression tests | VERIFIED on PR head | CI run 47949332922 completed successfully for `56856d475af4ad184dd648b4ae566e84e8ff4dc8` |
| Dependency Review | VERIFIED on PR head | CI run 47949332837 completed successfully for the PR head |
| Local OpenSCAD exports (2 STL, 2 PNG, 6 SVG) | VERIFIED | OpenSCAD 2021.01; export and manifest checks passed locally |
| SVG XML and manifest checksum/size validation | VERIFIED | Local validation for the PR head |
| Independent reviewer approval | UNVERIFIED | GitHub PR #6 has no submitted review records |
| Physical fit, mechanical/electrical safety, PPE performance | UNVERIFIED | No physical prototype or qualified test evidence |

The merge commit has two completed successful check runs recorded by GitHub. Do not interpret this as evidence of physical safety or a complete independent review. The PR was merged without a recorded submitted review; this is retained as a governance exception/evidence gap, not retroactively described as independently approved.

## CAD artifact

- Name: `zhelm-cad-previews-8da30bd158cb2ffdb14c7fb75c1a5d8d49ecbe6c`
- Artifact ID: `16121305843`
- Size: 407,593 bytes
- SHA-256 digest: `560eebaa9d4977794c205bf75a326234807cd287082ae29a801396da7d00a5f1`
- Created: 2026-12-08
- Expires: 2026-12-15 00:33:54 UTC
- [Download artifact ZIP](https://api.github.com/repos/cvsz/zhelm/actions/artifacts/16121305843/zip)

The artifact is temporary and must not be treated as a permanent release archive.

## Engineering status

| Area | State | Evidence / limitation |
|---|---|---|
| Parametric CAD source and reproducible preview pipeline | VERIFIED | CI/local parse and export; concept only |
| Exploded-view presentation regression | VERIFIED | Explicit offset propagation and distinct assembled/exploded exports |
| CAD fit, dimensions, tolerances, optics, ventilation | UNVERIFIED | No measured headform or engineering validation |
| Electronics | NOT STARTED | No approved schematic, BOM, or hardware evidence |
| Firmware | NOT STARTED | No executable firmware evidence |
| Companion | NOT STARTED | No application implementation evidence |
| Physical prototype | NOT STARTED | No assembled prototype or physical tests |
| Independent mechanical/electrical safety review | BLOCKED | Qualified independent review not obtained |
| Powered human-worn operation | BLOCKED | Requires independent review of exact assembled revision and explicit approval |

## Safety and scope

ZHelm is not certified PPE or protective equipment. The current CAD faceplate is static; no actuator, hinge, linkage, motor mount, or powered-motion logic is represented. Preview meshes and SVG projections are visualization artifacts, not manufacturing drawings or evidence of wearable safety.

Manual removal and local motor isolation must be independent of firmware and power. No automatic closure while worn. AI, voice, wireless, and remote clients cannot override local interlocks. Do not charge while worn.

## Next gates

1. Review all six orthographic views against product requirements.
2. Establish a measured headform and fit envelope.
3. Assess visibility, ventilation, balance, service access, and manual removal.
4. Define revisioned module interfaces, tolerances, and manufacturing requirements.
5. Complete independent design and safety reviews before adding any moving geometry.
6. Keep electronics, firmware, companion, and physical validation as separate gated workstreams.
