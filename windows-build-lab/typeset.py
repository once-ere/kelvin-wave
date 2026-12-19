"""Convert this lab's small Markdown vocabulary to the standalone Guide.tex."""
from pathlib import Path
import re

ROOT = Path(__file__).resolve().parent
PREAMBLE = r"""% !TeX program = pdflatex
% !TeX encoding = UTF-8
% Generated from README.md by typeset.py. This file also compiles on its own.
\documentclass[11pt,letterpaper]{article}
\usepackage[T1]{fontenc}
\usepackage{lmodern}
\usepackage{textcomp,upquote}
\usepackage{xcolor}
\usepackage{amsmath}
\definecolor{ink}{HTML}{142D44}
\definecolor{sea}{HTML}{006863}
\definecolor{pale}{HTML}{E6F4F2}
\definecolor{muted}{HTML}{405973}
\usepackage[colorlinks=true,urlcolor=sea,linkcolor=sea,bookmarksnumbered=true]{hyperref}
\hypersetup{pdftitle={The Microsoft build and the signed runtime},pdfauthor={Kelvin Wave project}}
\setlength{\oddsidemargin}{0pt}
\setlength{\evensidemargin}{0pt}
\setlength{\textwidth}{6.5in}
\setlength{\textheight}{9.18in}
\setlength{\topmargin}{-0.55in}
\setlength{\headheight}{0pt}
\setlength{\headsep}{0pt}
\setlength{\footskip}{23pt}
\setlength{\parindent}{0pt}
\setlength{\parskip}{6pt}
\setlength{\emergencystretch}{1.5em}
\renewcommand{\familydefault}{\sfdefault}
\pagestyle{empty}
\newcommand{\lesson}[3]{%
  \pdfbookmark[0]{#2}{section#1}%
  {\small\bfseries\color{sea}KELVIN WAVE\enspace / \enspace WINDOWS 11\hfill #3\enspace / \enspace #1}\par
  {\color{sea}\hrule height 1.1pt}\vspace{9pt}
  {\color{ink}\fontsize{22}{25}\selectfont\bfseries #2\par}\vspace{2pt}}
\newcommand{\subtopic}[1]{\par\addvspace{6pt}{\color{sea}\large\bfseries #1\par}\nopagebreak}
\newcommand{\note}[1]{\par\addvspace{4pt}\begingroup\setlength{\fboxsep}{9pt}%
\colorbox{pale}{\parbox{\dimexpr\linewidth-2\fboxsep\relax}{\raggedright #1}}\par\endgroup}
\newcommand{\finish}[2]{\vfill{\color{muted}\hrule height 0.4pt}\vspace{2pt}
{\small\color{muted}Build and run \enspace / \enspace Rust, C3 and Python\hfill #1\enspace of\enspace #2}\par}
\begin{document}
\color{ink}\raggedright
\linespread{1.05}\selectfont
"""
LITERAL = {
    "\\": r"\textbackslash{}", "&": r"\&", "%": r"\%", "$": r"\$",
    "#": r"\#", "_": r"\_", "{": r"\{", "}": r"\}",
    "~": r"\textasciitilde{}", "^": r"\textasciicircum{}",
    "’": "'", "“": chr(96)*2, "”": "''", "–": "--", "×": r"\(\times\)",
    "−": r"\(-\)", "²": r"\textsuperscript{2}", "³": r"\textsuperscript{3}",
}
TICK = chr(96)
TOKEN = re.compile(r"\*\*([^*]+)\*\*|\x60([^\x60]+)\x60|\[([^\]]+)\]\((https?://[^)]+)\)")


def escape(text):
    return "".join(LITERAL.get(c, c) for c in text)


def inline(text):
    # Escape ordinary prose before it reaches TeX. Only our own marked math
    # blocks below contain mathematical commands. URLs are always explicit.
    parts = []
    start = 0
    for m in TOKEN.finditer(text):
        parts.append(escape(text[start:m.start()]))
        bold, code, label, url = m.groups()
        if bold:
            parts.append(r"\textbf{" + inline(bold) + "}")
        elif code:
            value = escape(code).replace(r"\_", r"\_\allowbreak{}")
            parts.append(r"{\small\ttfamily " + value + "}")
        else:
            parts.append(r"\href{" + url.replace("#", r"\#") + "}{" + escape(label) + "}")
        start = m.end()
    return "".join(parts) + escape(text[start:])


def render(body):
    for block in body.strip().split("\n\n"):
        if block.startswith("### "):
            yield r"\subtopic{" + inline(block[4:]) + "}"
        elif block.startswith(TICK*3):
            lines = block.splitlines()
            assert lines[-1] == TICK*3, "unclosed code fence"
            assert all(len(line) <= 86 for line in lines[1:-1]), block
            yield "{\\color{muted}\\fontsize{9.7}{12}\\selectfont\\begin{verbatim}\n" + "\n".join(lines[1:-1]) + "\n\\end{verbatim}\n}"
        elif block.startswith("> "):
            yield r"\note{" + inline(block[2:]) + "}"
        elif block.startswith("|"):
            # Four short columns give the six experiment routes on page one.
            rows = [r.strip("|").split("|") for r in block.splitlines()]
            yield r"{\small\renewcommand{\arraystretch}{1.33}\begin{tabular*}{\linewidth}{@{\extracolsep{\fill}}llll@{}}"
            for n, row in enumerate(rows):
                if n == 1:
                    yield r"\hline"
                    continue
                cells = [inline(cell.strip()) for cell in row]
                if n == 0:
                    cells = [r"\textcolor{sea}{\textbf{" + cell + "}}" for cell in cells]
                yield " & ".join(cells) + r" \\"
            yield r"\end{tabular*}\par}"
        elif block.startswith("$"):
            assert block.endswith("$$")
            yield r"\[" + block[2:-2].strip() + r"\]"
        else:
            yield inline(block) + r"\par"


if __name__ == "__main__":
    source = (ROOT / "README.md").read_text(encoding="utf-8")
    # Each level-two heading starts a page. The title page uses level one.
    sections = re.split(r"^##? ", source, flags=re.M)[1:]
    result = [PREAMBLE]
    for i, section in enumerate(sections, 1):
        title, body = section.split("\n", 1)
        group = ("FOUNDATIONS" if i <= 4 else "SETUP" if i <= 7 else
                 "EXPERIMENTS" if i <= 13 else "VERIFICATION")
        result.append(rf"\lesson{{{i:02}}}{{{escape(title)}}}{{{group}}}")
        result.extend(render(body))
        result.append(rf"\finish{{{i:02}}}{{{len(sections)}}}")
        if i != len(sections):
            result.append(r"\clearpage")
    result.append(r"\end{document}")
    (ROOT / "Guide.tex").write_text("\n".join(result) + "\n", encoding="utf-8", newline="\n")
