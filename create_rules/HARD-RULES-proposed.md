# Proposed hard rules for kelvin-wave

## A. Scope, authority and time

**Decision requested.** Adopt these rules for the six Kelvin-wave lessons and their supporting software. This is a proposal. It takes effect only after the owner approves it. Preserve earlier records with their original scope and dates.

**A1. Identify the working copy.** Git records changes to files. A working copy is the local folder containing the project and its Git version history. On Windows start in `D:\Developer\github\kelvin-wave`. On macOS the expected development folder is `/Users/nsh/Developer/github/kelvin-wave`. A guest is a separate virtual computer. In a guest or on Linux use the verified checkout there. Run `git rev-parse --show-toplevel` and change to the printed folder before using relative paths.

**A2. Verify the destination.** The repository is `https://github.com/once-ere/kelvin-wave.git`. Its publication branch is `main`. A commit is a saved revision identified by Git. Record the current commit with `git rev-parse HEAD`, the destination with `git remote get-url origin` and the starting changes with `git status --short --branch`. Stop publication if any destination or branch is unexpected.

**A3. Respect the requested computer.** Use the designated local machine for calculations. A request for a particular operating system permits testing there. Identify the processor, operating system and tools actually used. Distinguish a new installation from a reinstallation. Never erase tools, transfer a license or use someone else's computer to simulate a clean start.

**A4. Verify local Wolfram execution.** WolframScript runs Wolfram Language programs. Locate the installed command, request its local kernel, and record the kernel version and system identity. A kernel evaluates code. Keep activation in the licensed environment. Mark missing activation as a blocker for that build. A transferred publication cannot qualify as a local rebuild.

**A5. Enforce 360 seconds.** An agent is a worker assigned a task. A stage is one declared unit of work with a named output and acceptance test. Before launching any stage or agent, record its command, purpose, start time and deadline. Use an elapsed-time clock and a cancellation mechanism that covers its children and any remote job. At 360 seconds stop unfinished work. An earlier owner deadline also applies. Waiting, retries and relabelling do not reset a clock.

**Required response to a timeout.** Confirm termination at the execution site. If confirmation is pending, say so. Record FAIL, the exact command with secrets redacted, its importance, elapsed time and partial evidence. Write a named `HANDOFF-<stage>-<run>.md` with the last verified result, missing work and safe continuation conditions. Notify the owner promptly. Continue independent work. Do not restart the stopped process without authorization.

## B. Decisions and teaching material

**B1. Report what happened.** Distinguish observations, deductions, assumptions and plans. If a reported result is false, retract it, identify the affected statements and correct the record. If evidence was invented, disclose the fabrication and its cause, withdraw dependent conclusions and pause for owner instructions.

**B2. Treat explicit instructions as requirements.** Record every requested platform, language, artifact and test. When a requirement cannot be met, state exactly which dependency or conflicting instruction prevents it. Pause the affected work for clarification. If the owner orders a complete stop, stop all work. For a timeout follow the explicit stop, record, notify and continue procedure.

**B3. Keep the original acceptance test.** Define what must be observed before running a test. Preserve failures alongside later attempts. A program that compiled has passed a compilation check only. A notebook that opened has passed an opening check only. Report substitutions separately.

**B4. Decide the outcome from evidence.** PASS requires every required check for the stated scope. FAIL records an unsuccessful attempt or missed deadline. BLOCKED records an unmet prerequisite. NOT RUN records a test that never started. Use one outcome per check, with a reason and an evidence location. An overall claim of completion requires every required check to pass.

## C. Self-contained documents

**C1. Serve both audiences.** Start each lesson with complete operating instructions and expected outputs. Present the technical argument first for a beginning physics doctoral student. Then explain the same argument for a high school student using the same symbols, units and assumptions.

**C2. Define before use.** Give each quantity a name, meaning, unit and sign convention. State the coordinate directions, reference state, governing assumptions and boundary conditions before deriving a result. Explain each approximation and its range of validity. Use established terminology.

**C3. Keep each lesson usable on its own.** Repeat the necessary installation, configuration, build, run, save, verification and shutdown steps for each notebook and platform. Supply the same prerequisites outside the notebook application so a first-time user can start. Include all necessary equations and definitions locally. Links may substantiate facts. They cannot replace required steps.

**C4. Deliver matching formats.** Provide Markdown, LaTeX source and compiled PDF for each new or revised manual, symbol list and provenance document. Compare the three versions, inspect every rendered page and verify the printed commands. Preserve filenames and existing notebook content unless changes are requested.

## C. Evidence and notation (continued)

**C5. Record provenance.** Provenance is the record of where a result came from and how to reproduce it. For each deliverable give its inputs, source revision, exact commands, environment, software versions, dates, expected and observed outcomes, limitations and output locations. Preserve both the failed and successful attempts. Exclude credentials, private launch addresses and license details.

**C6. Maintain a project symbol register.** In the master provenance list the lesson, file, original symbol, physical meaning, dimensions, units, coordinate convention and adopted notation. Inspect every affected file for conflicts. Give different quantities distinct names within an argument. Document each conversion and verify all affected equations, code, tables and labels. Each lesson must also include its own definitions.

## D. Programs and predictions

**D1. Keep sources with their subject.** Use the folders `01-shallow-water`, `02-baroclinic-ocean`, `03-rotating-channel`, `04-equatorial-topology`, `05-warming-climate` and `06-fjords-lakes`. Keep `rust`, `c3` and `wolframscript` inside each. Preserve independent build directories. Include the methods, data and code needed to reproduce every result and visual.

**D2. Explain the implementation.** Comment the equations, units, numerical choices, boundary cases and failure checks where they are implemented. Give complete commands from a stated working directory for obtaining dependencies, compiling, linking, testing and running. For interpreted programs specify the interpreter and arguments. Include expected results and failure messages.

**D3. Preserve language requirements.** Use Rust for new calculations unless directed otherwise. Maintain all three existing editions. CMake reads the instructions for compiling and linking a project. Use it for every C3 build. Run each WolframScript publisher from its local source. When Python or C is requested, build or execute it independently and identify the libraries used.

**D4. Run and compare.** Use identical inputs, units, boundary conditions and sampling points when comparing implementations. Set numerical tolerances before the comparison and explain their basis. Record actual differences. Test a known limit and an input that must fail. Never treat two calls to a shared calculator as two independent implementations.

**D5. Explain every prediction visually.** Give each prediction a labelled diagram or graph showing the relevant quantities and their relationship. Label axes with units and identify parameters, legends and reference directions. For a time-dependent prediction include an animation with a visible time scale. Document what the viewer should see and why.

## E. Scientific claims and review

**E1. Give every claim an identifier.** A claim is a statement that can be checked, including an equation, sign, magnitude, limiting case or interpretation. Assign a unique identifier and state its scope. A check is a reproducible test of that specific statement. A calculation about a related variable is insufficient.

**E2. Keep one claims ledger.** A ledger is a table with one row per claim. Include the identifier, file, location, exact statement, assumptions and evidence. Use COMPUTED for a passing check with its identifier, program revision, inputs, tolerance and result. Use CITED for a source with an exact page, section or equation. Use ASSUMED for an explicit model premise. Label unfinished calculations NOT COMPUTED in working notes and exclude them from established results.

**E3. Check the ledger before publication.** Before building a release document, run a check for duplicate or missing identifiers, missing evidence and references to failed or stale computations. Require the same claims in each format. A missing check program blocks release. A parser can check identifiers. A reviewer must still find substantive statements that were never marked.

**E4. Test negative statements precisely.** For an exact zero give the mathematical identity and its conditions. For a small effect give a comparison scale, numerical threshold and domain. Require two independently implemented calculations in different languages on the same inputs, including a case where the effect is detectable when applicable. Finite samples alone cannot establish a universal identity.

**E5. Require independent review.** A reviewer other than the author must compare the document and ledger, identify missing claims and record findings. Give the reviewer only the finished document and its ledger. If no independent review is available, mark review pending and withhold a reviewed-release designation. Never invent a reviewer.

**E6. Check before asserting.** For computed results, write the test, run it, retain the output and then state the conclusion. For cited results verify the original source and its assumptions. For adopted premises state the assumption before using it. When a model or input changes, rerun the dependent checks.

## F. Numerical methods

**F1. State the mathematical problem first.** Distinguish a formula that can be evaluated directly from an equation requiring numerical integration. Identify the unknowns, independent variables, constraints, initial data and any boundary data. Record the implementation and its actual method. A local Wolfram calculation must use the activated local product.

**F2. Respect the method constraint.** Do not use the classical fourth-order Runge–Kutta method, abbreviated RK4, for this project. If the required method is missing, stop the affected calculation and record the limitation. Do not silently select a default method.

**F3. Select an applicable solver.** SUNDIALS is a collection of numerical solvers. For ordinary differential equations, which specify derivatives of the unknowns, prefer CVODE. For equations combining differential and algebraic constraints, use IDA where applicable and check that the initial values satisfy those constraints. Use the owner's platform-specific rustSolveIt implementation for Rust and Python. Record the precise repository, revision and invoked method.

**F4. Verify solver use and accuracy.** When the owner requires IDA in Wolfram's numerical equation solver `NDSolve`, demonstrate that the requested method actually ran. Report the settings that govern allowable errors. Repeat with tighter settings and compare against an independent solution or a stated physical constraint. A direct evaluation of a formula needs no invented integration step.

## G. Kelvin-wave conventions

**G1. Fix orientation.** Draw the boundary and coordinate axes. Label the positive directions of travel, displacement and rotation. State the hemisphere and how the sign of rotation enters the equations. Identify any change of convention between sources before comparing signs.

**G2. Derive the force law.** When introducing a pressure force, draw a small fluid element with labelled faces. Compare pressures at the same elevation, resolve forces, divide by mass and show how the adopted approximations enter. Explain the sign and check units. Repeat the argument in ordinary language.

**G3. Agree on what moves.** Distinguish the displacement of a surface or internal interface, fluid velocity, propagation of a wave crest and transport of energy. Identify which observable each picture measures. Test only the claimed relationship and state the conditions under which it was checked.

## H. Build and notebook acceptance

**H1. Use Cargo for every Rust calculation.** Cargo is the Rust package and build tool. Give each executable project its own `Cargo.toml`, source under `src/main.rs` or `src/bin/`, tests and build output. Include the lockfile for reproducible executable builds. From that package run `cargo build --release --locked`, `cargo test --release --locked` and `cargo run --release --locked --` with its documented arguments. Record the actual output.

**H2. Identify what JupyterLab opens.** A notebook contains text, pictures and executable cells. A publisher constructs a notebook and its media. JupyterLab is the browser application that opens it. The posim kernel evaluates its calculation cells. For a rebuild, start with a fresh output directory, verify the new files and test a copy of those exact files. Record a fingerprint, a number calculated from the file bytes, for each. Preserve student edits.

**H3. Test all requested editions.** A full run covers six subjects in each of three languages, or 18 notebooks. In JupyterLab confirm posim, clear previous output, run all cells, compare every reply, save, close, reopen and verify the saved result. Execute a practice copy cell by cell, restart the kernel and rerun. Check shutdown. Record each phase separately.

**H4. Verify the media.** For the current 18 notebooks expect 36 diagrams, 36 graphs, 18 maps and 36 videos. Compare the displayed images with their files and their physical predictions. Play every video to completion, record interruptions and dropped frames, and independently decode all 96 pictures per video. Review labels and motion. Keep browser evidence distinct from file checks.

## J. Publication and handoff

**J1. Publish to main.** Review and stage only the requested files. Check the staged changes, commit each completed deliverable promptly and push with `git push origin HEAD:main` after checking the destination. Verify that the remote revision matches the local one. Report any mismatch. Never force a push.

**J2. Bound automation.** Use a single publication by default. A recurring publisher needs explicit authorization, a fixed file list and a stop time. If authorized for 60-second intervals, respect the 360-second limit for the process and stop on conflicts. Do not leave a publisher running after the task ends.

**J3. Protect the owner's work.** Preserve unrelated edits and deletions. Keep private information, build caches and credentials out of Git. If publication fails, record the command, error, local commit and remaining step. Continue unaffected work and report the exact publication status.
