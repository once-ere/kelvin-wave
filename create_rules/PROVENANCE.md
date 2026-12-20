# Provenance of the kelvin-wave rules proposal

## 1. Source and transformation

**Scope.** On 20 December 2026 I prepared a proposed operating policy for the owner's review in the `create_rules` directory of `https://github.com/once-ere/kelvin-wave.git`. The starting commit was `3385499888eb78a218e871ae1b22e4f3ca9b29ba`. The source was supplied locally. Adoption is a separate owner decision. No policy launcher, scheduled publisher or project calculation was started for this work.

**Original.** I read `HARD-RULES-WORKSPACE.tex` inside `create_rules`. The supplied file has 10,672 bytes. A second supplied copy at the repository root has identical bytes. Both originals are preserved. Neither file is an instruction to redirect this work to a different project.

**Exact substitution.** From the repository root enter `Set-Location -LiteralPath .\create_rules` in PowerShell. Python 3 performed a case-sensitive byte replacement equivalent to the following expression, where `source` is the original byte string. The expression is `source.replace(b"WORKSPACE", b"kelvin-wave")`. I verified eight replacements, no remaining placeholder and equality of the complete output with this transformation. The resulting file is `HARD-RULES-tmp.tex`.

**Transcription.** I converted the edited text to `HARD-RULES-tmp.md`. Section commands became headings, numbered labels became bold text, paths became code and URLs became links. I removed the typesetting preamble and automatic contents instructions. Display equations retain their LaTeX bodies. The nine sections A through H and J retain all 37 original rule identifiers in order. The original wording and the mathematical assertions in section G were transcribed without evaluating their truth.

**Fingerprint check.** A SHA-256 fingerprint is a number calculated from all bytes of a file. In PowerShell use `Get-FileHash -Algorithm SHA256 .\HARD-RULES*.tex`. The following values are in hexadecimal, a notation using sixteen digits.

**Template.** `c2075f429ca714c818553bab99078e5159e9a6199fd08254ab420e192856a75f`

**Edited LaTeX.** `21544c9e9ac67c8104d0ec72fcb603ebc6ac63024270beb1a415c9c867d994b5`

## 2. Editorial decisions and their consequences

**A1–A5 and B1–B4.** The input assumes one Mac and simultaneously orders a pause, termination and continued work. The proposal names the real repository, distinguishes the working computer from a virtual guest and makes the consequence depend on the event. At 360 seconds terminate the overdue process, confirm its status, document the command and purpose, create a named handoff, notify the owner and continue independent tasks. Deliberate fabrication requires disclosure and a pause. Changing the test cannot turn a failure into a pass.

**C1–C6.** The project serves both doctoral students and high school readers. Give the technical account first and then a second explanation. Repeat essential instructions so a student can start outside the notebook. Preserve the three document formats and the master symbol register. Evidence links can identify sources without forcing the reader to follow them for missing definitions.

**D1–D5 and H1–H4.** The generic language preference omitted C3. Keep six independent subject directories and the three required languages. Retain Cargo packaging and add three new rules for the publisher, notebook and media checks. This produces 40 numbered rules. The distinction matters because three notebooks using the same calculator do not constitute independent physical calculations.

**E1–E6.** The original demanded a program for every statement while allowing citations and assumptions. Require each claim to declare its evidentiary basis. Keep unresolved computations out of established results. A finite precision test of small magnitude cannot prove an exact zero. Preserve independent auditing and mark it pending whenever no reviewer is available.

**F1–F4 and G1–G3.** Retain the exclusion of classical fourth-order Runge–Kutta integration and the preferred solvers when applicable. Do not demand an integration step for an explicit formula. The original G rules concern spinor connections and a particular book. Replace their subject matter with Kelvin-wave orientation, force derivation and observable quantities while retaining their demand for explicit conventions.

**J1–J3.** Preserve immediate direct publication of completed work to the verified main branch without force. Replace automatic indefinite pushes with a bounded, explicitly authorized schedule. This is a proposed change to the template. It reduces accidental publication of unfinished work and respects the process deadline.

## 3. Reproduction and verification

**Repository evidence.** I used `git ls-files` and read notebook metadata at the starting revision. There are six lesson Cargo manifests, six CMake configurations and six WolframScript entry points. All 18 tracked notebooks select the posim kernel. Each has two diagrams, two graphs, one field map and two videos. Those counts give 90 still images and 36 movies. They describe the files present. No live notebook execution or playback is claimed in this document.

**Composition.** I drafted the proposed Markdown from the transcription and prepared equivalent LaTeX from the same paragraphs. I used the same approach for this record. The filenames share the stems `HARD-RULES-proposed` and `PROVENANCE`. Markdown headings and emphasis become LaTeX headings and bold text. Literal identifiers and addresses use fixed-width text.

**Compilation.** I used the local MiKTeX 26.5 installation of pdfTeX 1.40.29. From `create_rules`, run the following command twice for each of `HARD-RULES-tmp.tex`, `HARD-RULES-proposed.tex` and `PROVENANCE.tex`, substituting the corresponding filename. The second pass resolves the contents page. Require a zero exit code after each command.

`pdflatex -interaction=nonstopmode -halt-on-error -file-line-error HARD-RULES-tmp.tex`

**Build details.** My runs used an absolute output directory under `tmp/pdfs/rules` and copied only the finished PDFs into `create_rules`. An initial restricted-shell attempt could not update MiKTeX's cache. A subsequent relative output argument was misread as a filename. Running the installed compiler with cache access and an explicit absolute output directory resolved both issues. The proposal's first pass also required escaping the Windows path. The exact template has one loose line in F3. Its source was preserved.

**Review.** Use `pdfinfo` to confirm page counts and `pdftoppm -png -scale-to 900` followed by a PDF filename and an image prefix to inspect every page. Expect four pages for the edited template, six for the proposal and three for this record. Verify section order, formula placement, readable path names and complete final paragraphs. The author performed this review. Independent approval, enforcement software, a full audit of project symbols and an audit of every physics claim are outside this document preparation task.

**Recommendation.** Adopt the proposal. It makes timeouts actionable, keeps mathematical explanations self-contained and distinguishes verified calculations from untested assumptions. An incomplete browser run cannot be represented as a successful full installation.
