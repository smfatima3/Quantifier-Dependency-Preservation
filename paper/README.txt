Quantifier Dependency Preservation and Semantic Equivalence in Lean–English Round-Trip Translation

Anonymous review manuscript for MathAI 2027

Use main.tex as the root document. The conference style and bibliography
style match the official template. Leave the final-copy switch commented.
Compile with XeLaTeX and BibTeX, or Tectonic. On Overleaf set the compiler
to XeLaTeX. The vector figure must remain in the same directory.

    xelatex main.tex
    bibtex main
    xelatex main.tex
    xelatex main.tex

Alternatively, run

    tectonic -X compile main.tex

For a clean rebuild, start in a fresh directory with the supplied files.
OpenReview.md contains the matching submission text. The source package
includes the compiled PDF for comparison. The evidence is distributed as
a separate supplement. The paper contains ten main-text pages and three
reference pages in the tested build. All 40 bibliography entries are cited.
The manuscript cites 31 works published or first posted from January 2021
through November 2026 and retains nine earlier sources.
