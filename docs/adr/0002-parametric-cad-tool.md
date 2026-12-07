# ADR 0002: Initial Parametric CAD Authoring Tool

- Status: Accepted for concept-stage authoring only
- Date: 2026-12-08
- Owner: @cvsz

## Context
ZHelm needs editable, text-based parametric source reviewed in Git. The first deliverable is an original design envelope, not a fabrication-ready assembly.

## Decision
Use OpenSCAD for initial concept authoring in `cad/zhelm.scad`. Use millimetres and explicit axes. Treat mesh exports as derived artifacts.

## Alternatives
- FreeCAD: stronger constrained sketches, assemblies, and engineering drawings; reconsider when measured dimensions and interfaces exist.
- Blender: stronger visual surfacing, weaker fit as authoritative dimensioned parametric source.
- Direct mesh authoring: rejected initially due weaker dimensional provenance.

## Consequences
The model uses envelope primitives. It does not model joints, actuation, visor optics, fit, ventilation performance, or safety. A later ADR may select FreeCAD for detailed mechanical engineering.

## Verification
Static source checks and OpenSCAD rendering are separate. Until rendered with a recorded version and inspected, rendering is NOT VERIFIED. No fabrication or wearable-safety claim follows from a successful render.
