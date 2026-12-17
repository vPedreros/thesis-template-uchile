%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%
%%  thesis.cls -- Thesis class for the Facultad de Ciencias Físicas y
%%                Matemáticas (FCFM), Universidad de Chile.
%%
%%  Modified from:
%%  https://www.overleaf.com/latex/templates/memoria-tesis-slash-fcfm-slash-uchile/scfhvdjsvhvs
%%
%%  Class options:
%%    english     -> English captions/babel (default: Spanish)
%%    contnum     -> theorems, lemmas, etc. share one counter (default)
%%    nocontnum   -> each theorem-like environment has its own counter
%%  Any other option is passed on to the 'book' class.
%%
%%  Personal macros do NOT belong here: put them in macros.tex.
%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% ---------------------------------------------------------------------------
% Class setup
% ---------------------------------------------------------------------------
\NeedsTeXFormat{LaTeX2e}[2009/09/24]
\ProvidesClass{thesis}[2026/12/17 FCFM thesis template]

\newif\if@contnum
\newif\if@en
\@contnumtrue
\@enfalse

\DeclareOption{english}{\@entrue}
\DeclareOption{contnum}{\@contnumtrue}
\DeclareOption{nocontnum}{\@contnumfalse}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{book}}
\ProcessOptions\relax
\LoadClass[12pt,letterpaper,oneside]{book}

% ---------------------------------------------------------------------------
% Engine setup: works with pdfLaTeX, LuaLaTeX and XeLaTeX
% ---------------------------------------------------------------------------
\RequirePackage{iftex}
\ifPDFTeX
	\RequirePackage[utf8]{inputenc}
	\RequirePackage[T1]{fontenc}
	\RequirePackage{lmodern}
\fi
% (LuaLaTeX/XeLaTeX use Unicode Latin Modern by default; load fontspec in
%  macros.tex if you want other fonts.)

% Allow some Greek characters typed directly in the source (any engine)
\RequirePackage{newunicodechar}
\newunicodechar{Λ}{\ensuremath{\Lambda}}
\newunicodechar{λ}{\ensuremath{\lambda}}
\newunicodechar{θ}{\ensuremath{\theta}}

% ---------------------------------------------------------------------------
% Language
% ---------------------------------------------------------------------------
\if@en
	\RequirePackage[english]{babel}
\else
	\RequirePackage[spanish, es-nolists, es-lcroman]{babel}
\fi

% ---------------------------------------------------------------------------
% Packages
% ---------------------------------------------------------------------------
\RequirePackage{amsmath, amssymb, amsthm, mathtools}
\RequirePackage{graphicx}
\RequirePackage{float}
\RequirePackage{xcolor}
\RequirePackage{indentfirst}
\RequirePackage{csquotes}
\RequirePackage{listings}
\RequirePackage{pgffor}     % \foreach (used for advisor/committee lists)
\RequirePackage{slashed}    % Feynman slash notation
\RequirePackage{tensor}     % tensor index notation
\RequirePackage{physics}    % derivatives, brackets, etc.
\RequirePackage[pdfpagelabels,hidelinks]{hyperref}
\RequirePackage[capitalize]{cleveref}

% ---------------------------------------------------------------------------
% Page layout
% ---------------------------------------------------------------------------
\RequirePackage[top=2cm, left=3cm, bottom=2cm, right=2cm, paper=letterpaper]{geometry}
\RequirePackage{caption}
\captionsetup[table]{position=above}
\RequirePackage[titletoc]{appendix}
\RequirePackage{titlesec}

% Numbering and table-of-contents depth: down to subsubsection
\setcounter{secnumdepth}{3}
\setcounter{tocdepth}{3}

% Space between paragraphs
\setlength{\parskip}{2ex}

% Tighter spacing inside lists
\let\oldenum\enumerate
\let\oldendenum\endenumerate
\renewenvironment{enumerate}{\oldenum\setlength{\parskip}{\smallskipamount}}{\oldendenum}
\let\olditem\itemize
\let\oldenditem\enditemize
\renewenvironment{itemize}{\olditem\setlength{\parskip}{\smallskipamount}}{\oldenditem}

% ---------------------------------------------------------------------------
% Bibliography (biblatex + biber)
% ---------------------------------------------------------------------------
\RequirePackage[backend=biber, style=numeric, sorting=none, citestyle=numeric-comp]{biblatex}
\ExecuteBibliographyOptions{bibencoding=utf8}
\InputIfFileExists{thesis.cfg}{}{}   % bibliography formatting tweaks
\addbibresource{references.bib}

% Optional note printed before the bibliography, e.g. a declaration on the
% use of generative AI. Set its text with \iadeclaration{...} in the
% front-matter file; it is printed only if
% \printbibliography[prenote=iadeclaration] is used in main.tex.
\newcommand{\iadeclaration}[1]{\defbibnote{iadeclaration}{#1}}
\defbibnote{iadeclaration}{}

% ---------------------------------------------------------------------------
% Caption names
% ---------------------------------------------------------------------------
\addto\captionsenglish{%
  \renewcommand{\contentsname}{Table of Contents}%
  \renewcommand{\appendixname}{Annex}%
  \renewcommand{\appendixtocname}{Annexes}%
  \renewcommand{\appendixpagename}{Annexes}%
}
\addto\captionsspanish{%
  \renewcommand{\appendixname}{Anexo}%
  \renewcommand{\appendixtocname}{Anexos}%
  \renewcommand{\appendixpagename}{Anexos}%
}

% Titles of some front-matter / back-matter pages (override in main.tex
% with \renewcommand if needed)
\if@en
	\newcommand{\annexesname}{Annexes}
	\newcommand{\annexlabel}{Annex}
	\newcommand{\acknowledgementsname}{Acknowledgements}
\else
	\newcommand{\annexesname}{Anexos}
	\newcommand{\annexlabel}{Anexo}
	\newcommand{\acknowledgementsname}{Agradecimientos}
\fi

% ---------------------------------------------------------------------------
% Annexes
% ---------------------------------------------------------------------------
\newcommand{\setupfirstannexformat}{%
    \titleformat{\chapter}[block]
    {\normalfont\huge\bfseries}
    {\annexlabel\ \thechapter: }
    {0.5em}
    {}
    \titlespacing*{\chapter}{0pt}{-20pt}{20pt}%
}
\newcommand{\setupsecondannexformat}{%
    \titleformat{\chapter}[block]
    {\normalfont\huge\bfseries}
    {\annexlabel\ \thechapter: }
    {0.5em}
    {}
    \titlespacing*{\chapter}{0pt}{50pt}{20pt}%
}

% Usage:
%   \begin{annexes}
%       \inputfirstannex{annexes/A-annex.tex}  % first annex: same page as title
%       \input{annexes/B-annex.tex}
%   \end{annexes}
\newenvironment{annexes}{%
    \chapter*{\annexesname}
    \addcontentsline{toc}{chapter}{\annexesname}
    \begin{appendices}
        \setupfirstannexformat
}{%
    \end{appendices}
}

\newcommand{\inputfirstannex}[1]{%
    \begingroup
        \renewcommand{\clearpage}{}%
        \renewcommand{\cleardoublepage}{}%
        \input{#1}%
    \endgroup
    \setupsecondannexformat
}

% ---------------------------------------------------------------------------
% Theorem-like environments
% ---------------------------------------------------------------------------
\renewenvironment{proof}[1][\proofname]{\par\pushQED{\qed}\normalfont\topsep6\p@\@plus6\p@\relax\trivlist\item[\hskip\labelsep\scshape\footnotesize#1\@addpunct{.}]\ignorespaces}{\popQED\endtrivlist\@endpefalse}

% For upright theorem text replace \itshape -> \normalfont
\newtheoremstyle{customstyle}{\baselineskip}{3pt}{\itshape}{}{\bfseries}{}{.5em}{}
\theoremstyle{customstyle}

\if@en
	\newtheorem{definition}{Definition}[chapter]
\else
	\newtheorem{definition}{Definición}[chapter]
\fi
\if@contnum
	\if@en
		\newtheorem{theo}[definition]{Theorem}
		\newtheorem{cor}[definition]{Corollary}
		\newtheorem{lema}[definition]{Lemma}
		\newtheorem{prop}[definition]{Proposition}
	\else
		\newtheorem{theo}[definition]{Teorema}
		\newtheorem{cor}[definition]{Corolario}
		\newtheorem{lema}[definition]{Lema}
		\newtheorem{prop}[definition]{Proposición}
	\fi
\else
	\if@en
		\newtheorem{theo}{Theorem}[chapter]
		\newtheorem{cor}{Corollary}[chapter]
		\newtheorem{lema}{Lemma}[chapter]
		\newtheorem{prop}{Proposition}[chapter]
	\else
		\newtheorem{theo}{Teorema}[chapter]
		\newtheorem{cor}{Corolario}[chapter]
		\newtheorem{lema}{Lema}[chapter]
		\newtheorem{prop}{Proposición}[chapter]
	\fi
\fi

% ---------------------------------------------------------------------------
% Title-page metadata
% ---------------------------------------------------------------------------
% Defaults (override in the front-matter file)
\def\@universidad{Universidad de Chile}
\def\@facultad{Facultad de Ciencias Físicas y Matemáticas}
\def\@lugar{Santiago de Chile}
\def\@logo{imgs/0_Logos/uchile.pdf}
\def\@anho{\the\year}
\let\@memoria\@empty
\let\@tesis\@empty
\let\@guia\@empty
\let\@coguia\@empty
\let\@depto\@empty
\let\@titulo\@empty
\let\@comision\@empty
\let\@auspicio\@empty

\newcommand{\universidad}[1]{\def\@universidad{#1}}  % university
\newcommand{\facultad}[1]{\def\@facultad{#1}}        % faculty
\newcommand{\depto}[1]{\def\@depto{#1}}              % department
\newcommand{\lugar}[1]{\def\@lugar{#1}}              % city
\newcommand{\logo}[1]{\def\@logo{#1}}                % path to logo file
\newcommand{\anho}[1]{\def\@anho{#1}}                % year
\newcommand{\titulo}[1]{\def\@titulo{#1}}            % title in Spanish
\newcommand{\tesis}[1]{\def\@tesis{#1}}              % degree (grado)
\newcommand{\memoria}[1]{\def\@memoria{#1}}          % professional title (título)
\newcommand{\guia}[1]{\def\@guia{#1}}                % advisor(s), comma separated
\newcommand{\coguia}[1]{\def\@coguia{#1}}            % co-advisor(s), comma separated
\newcommand{\comision}[1]{\def\@comision{#1}}        % committee, comma separated
\newcommand{\auspicio}[1]{\def\@auspicio{#1}}        % funding (use \\ between lines)

% ---------------------------------------------------------------------------
% Title page
% ---------------------------------------------------------------------------
\renewcommand{\maketitle}{%
	\begin{titlepage}
		\begin{minipage}{1.6cm}
			\includegraphics[scale=.12]{\@logo}
		\end{minipage}
		\begin{minipage}[t]{12cm}
			\MakeUppercase\@universidad\\\MakeUppercase\@facultad\\\MakeUppercase\@depto
		\end{minipage}

		\vspace{1.5cm}
		\centering
			\MakeUppercase\@title
		\vspace{1.5cm}

		\ifx\@tesis\@empty\else
			TESIS PARA OPTAR AL GRADO DE \MakeUppercase\@tesis
		\fi
		\ifx\@memoria\@empty\else
			\ifx\@tesis\@empty\else
				\\\bigskip
			\fi
			MEMORIA PARA OPTAR AL TÍTULO DE \MakeUppercase\@memoria
		\fi

		\vspace{1.5cm}
			\MakeUppercase\@author

		\vspace{1.5cm}
			\foreach \x [count=\xi] in \@guia {
				PROFESOR GUÍA\ifnum\xi>1 \ \xi \fi:\\ \MakeUppercase\x\\
			}

		\ifx\@coguia\@empty\else
		\vspace{1cm}
			\foreach \x [count=\xi] in \@coguia {
				PROFESOR CO-GUÍA\ifnum\xi>1 \ \xi \fi:\\ \MakeUppercase\x\\
			}
		\fi

		\ifx\@comision\@empty\else
		\vspace{1cm}
			MIEMBROS DE LA COMISIÓN:\\
			\foreach \x in \@comision { \MakeUppercase\x\\ }
		\fi

		\ifx\@auspicio\@empty\else
		\vfill
			\normalfont
			Este trabajo ha sido parcialmente financiado por:\\
			\@auspicio
		\fi

		\vfill
			\MakeUppercase\@lugar\\ \MakeUppercase\@anho
	\end{titlepage}

	\hypersetup{
		pdfauthor = {\@author},
		pdftitle  = {\@title}
	}
}

% ---------------------------------------------------------------------------
% Front-matter environments
% ---------------------------------------------------------------------------
% Header block shared by the abstract and the resumen
\newcommand{\@summaryheader}{%
	{\setlength{\parskip}{0pt}%
    \noindent\hspace{0.35\textwidth}%
	\begin{minipage}{0.65\textwidth}
        \begin{flushleft}
            \MakeUppercase{Resumen de la tesis para optar al grado de \@tesis}

            \MakeUppercase{Por: \@author}

            \MakeUppercase{Fecha: \@anho}

            \MakeUppercase{Prof. Guía: \@guia}
        \end{flushleft}
	\end{minipage}
	}%
}

% Spanish summary (uses \titulo)
\newenvironment{resumen}{%
	\clearpage
	\@summaryheader
	\begin{center}
		\MakeUppercase\@titulo
	\end{center}
}{\vfill\null}

% English abstract (uses \title)
\newenvironment{abstract}{%
	\clearpage
	\@summaryheader
	\begin{center}
		\MakeUppercase\@title
	\end{center}
}{\vfill\null}

\newenvironment{dedication}{%
	\clearpage
	\null
	\vspace{\stretch{1}}
	\begin{flushright}
	\itshape
}{%
	\end{flushright}
	\vspace{\stretch{2}}
	\null
}

\newenvironment{acknowledgements}{%
	\clearpage
	\chapter*{\acknowledgementsname}
}{\vfill\null}

% Front-matter page style: roman numbers, centred footer
\newcommand{\ps@front}{%
	\renewcommand{\thepage}{\roman{page}}%
	\renewcommand{\@oddhead}{}%
	\renewcommand{\@evenhead}{}%
	\renewcommand{\@oddfoot}{\hfill\thepage\hfill}%
	\renewcommand{\@evenfoot}{\hfill\thepage\hfill}%
}

\let\oldfrontmatter\frontmatter
\renewcommand{\frontmatter}{%
	\pagestyle{front}%
	\oldfrontmatter
}

% cleveref: print ranges as "Eqs. (1)--(3)" instead of "(1) to (3)"
\newcommand{\crefrangeconjunction}{--}

\endinput
