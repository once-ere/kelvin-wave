# Only course data may be exchanged between the publisher and a reader.
# Never copy a Jupyter runtime folder, launch token, executable or license.
set(expected
  calculations/experiment.csv calculations/field.csv calculations/graph.csv
  calculations/profiles.csv calculations/scalars.csv claims/README.md
  figures/balance.png figures/field.png figures/geometry.png graphs/comparison.png
  graphs/profiles.png hypotheses/README.md lesson.ipynb lesson.posim
  verification/comparisons.csv verification/transcript.txt videos/profiles.webm videos/wave.webm)
list(SORT expected)
