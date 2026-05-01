# Reference Notes

## Paper route summary

The strongest current route is:

`ER7-900 + handling operation + 3-5-3 polynomial + improved GWO + MATLAB comparative simulation`

This is supported by both the English 2025 `Machines` paper and the 2025 Chinese
paper on improved GWO.

## Extracted ER7-900 parameters

Source:
`C:\Users\TR\Desktop\文献\ER7-900 工业机器人机械使用维护手册 V1.8.4.PDF`

- Robot model: ER7-900
- Axes: 6
- Mounting: floor / ceiling
- Max reach: 911 mm
- Payload: 7 kg
- Repeatability: +/-0.03 mm
- Body weight: 38 kg

Joint speed limits:

- J1: 300 deg/s
- J2: 255 deg/s
- J3: 320 deg/s
- J4: 450 deg/s
- J5: 450 deg/s
- J6: 720 deg/s

Joint range limits:

- J1: +/-170 deg
- J2: +100 to -135 deg
- J3: +200 to -75 deg
- J4: +/-190 deg
- J5: +/-120 deg
- J6: +/-360 deg

Wrist static torque:

- J4: 16 Nm
- J5: 16 Nm
- J6: 9 Nm

Wrist inertia:

- J4: 0.45 kg*m^2
- J5: 0.45 kg*m^2
- J6: 0.14 kg*m^2

## Handling-scene framing

The user confirmed the target application is handling. That gives the paper a
stronger engineering story than a generic trajectory-optimization study.

Recommended framing:

- target task: repetitive pick-and-place or transfer handling;
- objective: shorten cycle time while preserving smooth motion and constraint
  feasibility;
- contribution: improve throughput and reduce motion shock in handling cycles.

## Key modeling choice

Because the manufacturer manual provides reliable joint constraints but not a full
public DH table, the safest current modeling choice is:

- use joint-space trajectory optimization;
- use real or representative joint waypoints;
- optimize time allocation under axis constraints.

This avoids inventing geometry that is not documented.

## Key reference patterns

### Machines 2025, 13, 764

Useful elements:

- English SCI-style framing
- 3-5-3 piecewise polynomial
- time-optimal objective based on segment durations
- comparative optimizer study
- convergence curves and trajectory smoothness figures

### 2025 Chinese improved GWO paper

Useful elements:

- Chinese journal wording and section rhythm
- trajectory-planning framing for manipulators
- improved GWO structure:
  cosine convergence + PSO-inspired update + Cauchy mutation + greedy rule
- direct comparison against PSO and standard GWO

## What should not be fabricated

- real hardware experiment claims
- ER7-900 DH parameters unless documented
- controller acceleration limits unless sourced or measured
- exact optimization gains before MATLAB output is generated
