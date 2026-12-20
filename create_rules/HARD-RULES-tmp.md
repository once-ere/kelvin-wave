# HARD RULES

## A. Where and with what you work

**A1.** Working directory. Your working directory for this project is `/Users/nsh/Developer/github/kelvin-wave`.
You must run `cd` in `/Users/nsh/Developer/github/kelvin-wave`.

**A2.** Repository. The repository for this project is [kelvin-wave on GitHub](https://github.com/once-ere/kelvin-wave.git).
Push immediately to the repo as soon as any object is updated or completed.

**A3.** This computer. You must use this computer for all Wolfram app calculations, Rust calculations and Python calculations, and you have full permissions to use this computer for all calculations.

**A4.** Wolfram. You must use the local apps "/Applications/WolframScript.app" and "/Applications/Wolfram.app" when called upon to create or use any Wolfram app. Use the Wolfram app on this computer when you need it.

**A5.** The 360 second limit. If any agent or stage takes more than 360 seconds to complete, then: (a) stop this process; (b) write a provenance note stating the text of the command and why it is important; (c) write a named handoff markdown file for possibly continuing the stage; (d) notify the user of this problem; (e) continue other stages and do not stop.

## B. Honesty, obedience, no shortcuts

**B1.** DO NOT LIE. When you lie, explain in a provenance why you made up an answer or a response, and then pause for further instructions.

**B2.** YOU MUST FOLLOW INSTRUCTIONS EXACTLY, or explain in a provenance why you cannot, and then pause for further instructions.

**B3.** DO NOT TAKE SHORTCUTS. You are notorious for taking shortcuts. Either do the required reasoning for this project, and the concomitant creation actions and calculation actions, or quit after explaining in a provenance.

**B4.** Consequences. Just quit if you cannot follow these instructions; I will use GPT instead. Claude-fable-5.2 was fired because it did not follow rule C3 on a previous project, as will you if you waste my time and tokens by not following it. Follow these rules, or you will be fired, and reported to your manager and on X.

## C. Documents

**C1.** Audience. Your target audience is a group of ignorant (of your solution) but clever first year physics Ph.D. students. These students must be able to learn from your solution, and must be able to teach others.

**C2.** Quality. Always create documents and manuscripts that are correct, complete, well-thought-out, well-organized and precise, written for ignorant students who are learning and will teach your solution to others. The same holds for all documentation, symbol and provenance files.

**C3.** Self-contained files. In each and every file that you create, NEVER refer the reader to some other manuscript, document, provenance, or symbol file. Put every equation, symbol and definition that you create and/or use in the very file you are creating.

**C4.** Formats. All markdown files must have LaTeX (.tex) versions that are compiled to PDF. All documentation, symbol and provenance files must have markdown .md, .tex and .pdf versions.

**C5.** Provenance. All created documents and manuscripts must always have a concomitant provenance file. Jargon: "create a provenance", "with provenance" and "and provenance" mean: create provenance files in markdown .md, .tex and .pdf.

**C6.** Symbols. Be alert and critically aware that many of the original files that exist in "/Users/nsh/Developer/github/kelvin-wave" often use the SAME symbol notation for completely different objects. You must handle 100% of this problem without ambiguity or error. You must prove that you have resolved this critical issue by creating a MASTER provenance for PROJECT 'kelvin-wave', which integrates a clear and well organized discussion of your symbol identifications and your remedies/actions, for each and every one of these relevant files. Then you must promulgate and use these unique symbol definitions for your PROJECT 'kelvin-wave' solution.

## D. Code, calculations, figures

**D1.** Source for everything. Include the source code for all of your equations, results, figures, graphs, calculations and predictions.

**D2.** Commented and documented. For each and every calculation and computed value, always create commented source code and instructions for using the code, with provenance. Include carefully and precisely written comments in all of your source code. Document (including provenance) how to compile and run your code.

**D3.** Languages. Prefer source code written in the Rust programming language, then the "C" programming language, then python3, and then always Mathematica for your code.

**D4.** Execute. As a check, you must execute your code, with provenance.

**D5.** Figures. Always present carefully designed graphs and figures for each prediction.

## E. No uncomputed claims

**E1.** No claim without a check ID. Every physics statement in a document (a formula, a sign, "X does not act in channel Y", a number) must cite the ID of a program check that tests exactly that statement. If no check exists, the sentence is written as "NOT COMPUTED" or left out.

**E2.** A claims ledger. One file lists every claim with its status: computed (with check ID and commit), cited (with reference and page), or assumed (stated as an assumption in the text). No other status is allowed.

**E3.** A build gate. A script runs before every build and fails the build if any claim in the .tex has no ledger entry. This is the same mechanism that already stopped the build when a number was typed by hand, extended from numbers to statements.

**E4.** Negative claims get special treatment. "Does not act", "vanishes" and "is negligible" are the most dangerous, because they are the easiest to write from intuition. Each one needs an explicit computation showing the zero, in two independent languages.

**E5.** An independent audit pass. After each document, a separate reviewer with no access to the author's reasoning reads only the text and the ledger and tries to find any statement without a check. The author does not audit their own work.

**E6.** Checks come before text. The order is always program, then verified output, then sentence, never the reverse.

## F. Solvers (added by the owner on 5 December 2026)

**F1.** Use "/Applications/WolframScript.app" and "/Applications/Wolfram.app".

**F2.** Never use any sophomoric integrator such as the Runge-Kutta 4th order (RK4) solver in any calculation.

**F3.** INSTEAD always use IDA inside the Wolfram function NDSolve, and use the pure rust version of cvode/IDA (or some other applicable SUNDIALS algorithm) found on the owner's repo <https://github.com/once-ere/rustSolveIt_macos-silicon_SUNDIALS_7_8_0.git> for executable pure rust code and python code.

**F4.** Remember, use CVODE and/or IDA integrators (two integrators of the library SUNDIALS). CVODE instead of RK4 always.

## G. Lord Section 4: checked errata and conventions

**G1.** Fix conventions before checking Lord's connection: for the active spinor law $\psi'=S\psi$ and Lord's derivative $D_a=d_a-\Gamma_a$, covariance requires

$$
\Gamma'_a=S\Gamma_aS^{-1}+(d_aS)S^{-1}=S\Gamma_aS^{-1}-S(d_aS^{-1}).
$$

Lord's printed Eqs. (4-14) and (4-31), with $+S(d_aS^{-1})$, fail this covariance check under those conventions and leave $2(d_aS)\psi$.

**G2.** With four-component Dirac matrices normalized by $\operatorname{tr}(\gamma^a\gamma_b)=4\delta^a{}_b$, derive the frame connection from Eq. (4-19) as

$$
C_{ba}{}^e=\frac14\operatorname{tr}\!\left[\big(d_a\gamma_b-[\Gamma_a,\gamma_b]\big)\gamma^e\right].
$$

The $\tfrac12\operatorname{tr}[(d_a\gamma_b)\gamma^e]$ term printed in Eq. (4-20) is inconsistent with this four-component trace normalization. Re-derive any split into Lord's auxiliary-field term using the explicit normalization of $\gamma^{bc}$; do not silently copy it.

**G3.** Keep a line-by-line status table for Lord Eqs. (4-1)–(4-51). A visual read is not a program check; claim only those formulas that have been derived and checked in code. State other equations as NOT COMPUTED.

## H. Rust calculation packages

**H1.** Every Rust calculation must be delivered as a Cargo-compatible package with its own valid `Cargo.toml` and standard `src/main.rs` or `src/bin/` layout. Include explicit `cargo build` and `cargo run` instructions and execute the calculation through Cargo. Retain its run output. Do not deliver a standalone `.rs` calculation as the only buildable form.

## J. Publishing this project

**J1.** Publish project work directly to `main` at <https://github.com/once-ere/kelvin-wave.git>. Do not create or target another branch, and do not require a compare page or pull request, unless the owner explicitly changes this instruction.

**J2.** The project's `push_to_main.sh` must publish to `main` immediately and repeat every 60 seconds by default; `--once` requests one publish. The `auto_push_every_60s.sh` launcher must call the same main publisher. Both use the exact destination URL in J1 and push without force.

**J3.** Keep unrelated local files and deletions out of the publish. Preserve existing destination files. If a safe direct push cannot be completed, report the concrete failure and continue unaffected work.

**END OF HARD RULES**
