# ER7-900 Paper Factory

This workspace is a practical starter kit for producing a journal-style paper on
time-optimal trajectory planning for an ER7-900 industrial robot in handling
operations, with as little extra learning overhead as possible.

## What is included

- `paper/paper_draft.md`
  A Chinese paper draft aligned to recent manipulator trajectory-planning papers.
- `paper/reference_notes.md`
  Extracted notes from the papers and the ER7-900 manual.
- `matlab/main_er7_900_demo.m`
  One-click MATLAB entry script for optimization, plotting, and exporting figures.
- `matlab/functions/`
  Reusable trajectory, constraint, and optimizer functions.
- `automation/run_matlab_demo.ps1`
  A PowerShell wrapper to launch MATLAB in batch mode.

## Current paper route

Recommended topic:

`面向搬运作业的 ER7-900 工业机器人时间最优轨迹规划`

This route is strong because it matches:

- your robot model and manufacturer constraints;
- the recent Chinese and English literature you collected;
- a workflow that can be completed by MATLAB simulation first, then upgraded with
  real teach-point or controller data;
- a realistic industrial application that fits ER7-900 payload and reach.

## Fast start

1. Open MATLAB R2024b.
2. Set current folder to `C:\Users\TR\Desktop\codex\matlab`.
3. Run:

```matlab
main_er7_900_demo
```

4. Exported figures and result files will appear in `matlab/output`.

Or use PowerShell:

```powershell
powershell -ExecutionPolicy Bypass -File .\automation\run_matlab_demo.ps1
```

## What you still need to provide for a stronger paper

The current workspace is intentionally usable without blocking on new knowledge,
but the following three inputs will significantly improve publication quality:

1. Real handling task path points.
   Best form: 4-8 teach points from the ER7-900 controller, either joint angles
   or Cartesian points with fixed tool posture.
2. Joint acceleration limits.
   The manual gives joint range and velocity limits, but not explicit
   acceleration limits. The demo uses conservative engineering placeholders.
3. Handling process details.
   For example: box transfer, tray loading, part pick-and-place, or workstation
   feeding. This lets us rewrite the experiment section with stronger realism.

## Honest boundary

The draft avoids claiming physical experiments that have not yet happened. Until
we have real robot data, the paper should be positioned as:

- MATLAB simulation validation;
- ER7-900 parameter-constrained joint-space trajectory optimization;
- comparative verification against baseline optimizers;
- a method study for handling operations.

## Next recommended step

Send me any one of the following and I can immediately upgrade the paper:

- a screenshot or export of actual teach points;
- a short description of the handling cycle;
- the controller manual page containing acceleration or servo settings;
- your preferred journal direction:
  `中文机械类`, `中文自动化类`, or `英文 SCI/MDPI 风格`.
