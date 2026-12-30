#############################################################################
# This macro library supports WeBWorK problems from the PreTeXt project named
# Active Calculus
#############################################################################


TEXT(
    MODES(
        HTML => '<div style="display:none;">' . general_math_ev3(<<'EOF') . '</div>',
\newcommand{\dollar}{\$}
\DeclareMathOperator{\erf}{erf}
\DeclareMathOperator{\arctanh}{arctanh}
              \DeclareMathOperator{\arcsec}{arcsec}
\newcommand{\amp}{&}
EOF
        TeX => '\ifdefined\ptxmacros\else ' . <<'EOF'
\newcommand{\dollar}{\$}
\DeclareMathOperator{\erf}{erf}
\DeclareMathOperator{\arctanh}{arctanh}
              \DeclareMathOperator{\arcsec}{arcsec}
\newcommand{\amp}{&}
\def\ptxmacros{}
EOF
. '\fi',
        PTX => ''
    )
);

# Return a string containing the latex-image-preamble contents.
# To be used by LaTeXImage objects as in:
# $image->addToPreamble(latexImagePreamble())

sub latexImagePreamble {
return <<'END_LATEX_IMAGE_PREAMBLE'
\usepackage{pgfplots}
\definecolor{blue}{HTML}{0000FF}
\definecolor{darkgreen}{HTML}{008000}
\definecolor{darkorange}{HTML}{ff8c00}

\colorlet{firstcolor}{blue}
\colorlet{secondcolor}{darkgreen}
\colorlet{thirdcolor}{darkorange}

\pgfplotsset{firstcurve/.style      = {color=firstcolor,  mark=none, line width=1pt, solid, ultra thick}}
\pgfplotsset{secondcurve/.style     = {color=secondcolor, mark=none, line width=1pt, solid, ultra thick}}
\pgfplotsset{thirdcurve/.style      = {color=thirdcolor,  mark=none, line width=1pt, solid, ultra thick}}

\pgfplotscreateplotcyclelist{acplotstyles}{%
  firstcurve\\%
  secondcurve\\%
  thirdcurve\\%
}

\pgfplotsset{every axis/.append style={
  axis lines=middle,
  grid = both,
  cycle list name=acplotstyles,
}}

\pgfplotsset{soliddot/.style        = {fill=darkorange,  mark=*, only marks}}
\pgfplotsset{hollowdot/.style       = {mark=*, only marks}}

\pgfplotsset{guideline/.style       = {color=gray, mark=none, line width=1pt, -}}
\tikzset{guideline/.style           = {color=gray, mark=none, line width=1pt, -}}

END_LATEX_IMAGE_PREAMBLE
}

1;
