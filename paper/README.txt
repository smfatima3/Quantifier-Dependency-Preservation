Quantifier Dependency Preservation and Semantic Equivalence in Lean-English Round-Trip Translation

Anonymous review version

Open main.tex as the root document. Use XeLaTeX and BibTeX with the
standard natbib and fancyhdr packages installed. The two conference style
files are unchanged from the MathAI 2027 template. The two vector figures
must be in the same folder as main.tex.

Local build commands

    xelatex main.tex
    bibtex main
    xelatex main.tex
    xelatex main.tex

Alternatively, run the following with Tectonic.

    tectonic -X compile main.tex

For Overleaf, upload the source files as one project and set the compiler
to XeLaTeX. Leave the final-copy switch commented for anonymous review.
The manuscript uses internal cross-references and plain bibliographic
identifiers. No link to an external resource appears in the paper.
