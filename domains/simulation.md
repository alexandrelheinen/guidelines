# Simulation

Practice for robot simulation with MuJoCo and Gazebo. Safety framing,
frames, and verification duties for software that moves a machine stay in
[robotics.md](robotics.md).

## Model assets

- Keep simulator models (MJCF, SDF, worlds, and meshes) in a dedicated
  assets directory, separate from algorithm code.
- Record the source and license of a vendored model beside that model.
- State units in model parameters the way
  [style/comments.md](../style/comments.md#units-scales-and-ranges-in-documentation)
  requires for documented quantities, and follow the frame conventions in
  [robotics.md](robotics.md#frames-units-and-time).

## Boundary with algorithm code

- Keep planning, control, and scene logic independent of the simulator.
  Only a bridge, a plugin, or a launch file talks to MuJoCo or Gazebo
  directly.
- Name the simulation mode in configuration and in test output, for
  example physics stepping versus a kinematic update, so a result is not
  read as the wrong kind of simulation.

## Verification

- Run headless simulation in CI for regression checks, and keep
  interactive viewers for local inspection.
- Qualify the simulator for the scenario under test before treating a
  simulation result as evidence about the real machine. See
  [robotics.md](robotics.md#verification).
- Use fixed seeds and recorded initial states when a simulation test must
  be repeatable.
