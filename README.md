# Thesis Template — FCFM, Universidad de Chile

[![Open in Overleaf](https://img.shields.io/badge/Open%20in-Overleaf-47A141?style=for-the-badge&logo=overleaf&logoColor=white)](https://www.overleaf.com/docs?snip_uri=https%3A%2F%2Fgithub.com%2FvPedreros%2Fthesis-template-uchile%2Farchive%2Frefs%2Fheads%2Fmain.zip&engine=pdflatex)

A ready-to-use LaTeX template for a **tesis de grado** (Magíster/Doctorado) or a
**memoria de título** at the Facultad de Ciencias Físicas y Matemáticas (FCFM),
Universidad de Chile.

It gives you the FCFM title page, the abstract/resumen pages, table of contents,
lists of figures and tables, numbered chapters, a bibliography and annexes.
**All you need to do is fill in your own information and write.**

Adapted from the
[Memoria/Tesis FCFM UChile](https://www.overleaf.com/latex/templates/memoria-tesis-slash-fcfm-slash-uchile/scfhvdjsvhvs)
Overleaf template by Nikolas Tapia M., Manuel Ortega, Alfredo Cádiz, Willy Maikowski,
Tomás Ahumada and Aidan Hogan. Released under the MIT License (see `LICENSE`).

---

## Contents

1. [Quick start (Overleaf)](#1-quick-start-overleaf)
2. [Quick start (your own computer)](#2-quick-start-your-own-computer)
3. [What each file does](#3-what-each-file-does)
4. [Step-by-step: make it yours](#4-step-by-step-make-it-yours)
5. [Everyday tasks](#5-everyday-tasks)
6. [Options and customisation](#6-options-and-customisation)
7. [Troubleshooting](#7-troubleshooting)
8. [Checklist before you submit](#8-checklist-before-you-submit)

---

## 1. Quick start (Overleaf)

The easiest way to use this template; nothing to install.

1. Click the button (log in to Overleaf if asked):

   [![Open in Overleaf](https://img.shields.io/badge/Open%20in-Overleaf-47A141?style=for-the-badge&logo=overleaf&logoColor=white)](https://www.overleaf.com/docs?snip_uri=https%3A%2F%2Fgithub.com%2FvPedreros%2Fthesis-template-uchile%2Farchive%2Frefs%2Fheads%2Fmain.zip&engine=pdflatex)

2. Overleaf creates a new project in your account with a copy of the template
   and compiles it. You should see a sample thesis with placeholder text.
3. Rename the project (click its name at the top) and start editing.

The copy is yours: changes you make don't affect this repository, and later
updates to the template don't affect your project.

**If the button doesn't work:** click the green **Code** button on this GitHub
page → **Download ZIP**, then in Overleaf go to **New Project → Upload Project**
and select the zip. Check under **Menu** that the **Compiler** is `pdfLaTeX` and
the **Main document** is `main.tex`.

Overleaf runs the bibliography tool (biber) for you automatically.

---

## 2. Quick start (your own computer)

Get a copy of the template in one of these ways:

- Click **Use this template → Create a new repository** on this GitHub page
  (gives you your own repository), or
- `git clone https://github.com/vPedreros/thesis-template-uchile.git my-thesis`, or
- **Code → Download ZIP** and unzip it.

### What you need

A full LaTeX distribution, which already includes everything this template uses
(including `biber`):

| System  | Install                                                        |
|---------|----------------------------------------------------------------|
| macOS   | [MacTeX](https://www.tug.org/mactex/)                          |
| Windows | [MiKTeX](https://miktex.org/) or [TeX Live](https://tug.org/texlive/) |
| Linux   | `sudo apt install texlive-full` (or your distribution's equivalent) |

A good editor helps: VS Code with the **LaTeX Workshop** extension, TeXstudio, or TeXShop.

### Compile

From inside the template folder, run:

```bash
latexmk -pdf main.tex
```

This runs LaTeX and biber as many times as needed and produces `main.pdf`.

If you don't have `latexmk`, run these four commands in order:

```bash
pdflatex main
biber main
pdflatex main
pdflatex main
```

To delete all the temporary files LaTeX creates:

```bash
latexmk -C
```

### Choosing a LaTeX engine

The template works with **pdfLaTeX**, **LuaLaTeX** and **XeLaTeX**. Pick one with latexmk:

```bash
latexmk -pdf main.tex        # pdfLaTeX (default, fastest)
latexmk -lualatex main.tex   # LuaLaTeX
latexmk -xelatex main.tex    # XeLaTeX
```

Use LuaLaTeX or XeLaTeX if you want to use system fonts (load `fontspec` in
`macros.tex`, e.g. `\usepackage{fontspec} \setmainfont{TeX Gyre Termes}`).
Otherwise pdfLaTeX is the simplest choice.

---

## 3. What each file does

```
Thesis_Template/
├── main.tex             ← The file you compile. Lists the chapters and annexes in order.
├── frontmatter.tex      ← Your name, title, advisor, committee, abstract, resumen,
│                          dedication and acknowledgements.
├── macros.tex           ← Your own shortcuts/commands (e.g. \R for ℝ).
├── references.bib       ← Your bibliography entries.
├── chapters/
│   ├── 0-introduction.tex
│   ├── 1-chapter-one.tex
│   ├── 2-chapter-two.tex
│   └── 3-conclusions.tex
├── annexes/
│   ├── A-annex.tex
│   └── B-annex.tex
├── imgs/                ← Put your figures here.
│   ├── 0_Logos/         ← University logos used on the title page.
│   └── example-figure.pdf
├── thesis.cls           ← Page layout and title-page design. You normally don't edit this.
├── thesis.cfg           ← How bibliography entries look. You normally don't edit this.
└── README.md            ← This guide.
```

**Files you will edit:** `frontmatter.tex`, `main.tex`, `macros.tex`,
`references.bib`, and everything in `chapters/`, `annexes/` and `imgs/`.

**Files you can leave alone:** `thesis.cls` and `thesis.cfg`.

---

## 4. Step-by-step: make it yours

### Step 1 — Choose the language

In `main.tex`, the first line is:

```latex
\documentclass[english]{thesis}
```

- Writing in **English**: leave it as it is.
- Writing in **Spanish**: remove `english`, i.e. `\documentclass{thesis}`.

This changes automatic words such as "Chapter/Capítulo", "Figure/Figura",
"Annex/Anexo" and "Acknowledgements/Agradecimientos".

### Step 2 — Fill in your details

Open `frontmatter.tex` and replace the placeholders:

| Command        | What it is                                   | Example |
|----------------|----------------------------------------------|---------|
| `\depto{}`     | Department                                   | `\depto{Departamento de Física}` |
| `\author{}`    | Your full name                               | `\author{María José Pérez Soto}` |
| `\title{}`     | Title in English                             | `\title{\textbf{Galaxy Clustering with ...}}` |
| `\titulo{}`    | Title in Spanish                             | `\titulo{\textbf{Agrupamiento de galaxias ...}}` |
| `\tesis{}`     | Degree (*grado*)                             | `\tesis{Magíster en Ciencias, Mención Física}` |
| `\memoria{}`   | Professional title (*título*), if applicable | `\memoria{Ingeniera Civil Eléctrica}` |
| `\guia{}`      | Advisor(s)                                   | `\guia{Ana Rojas}` |
| `\coguia{}`    | Co-advisor(s), optional                      | `\coguia{Pedro Díaz}` |
| `\comision{}`  | Committee members                            | `\comision{Ana Rojas,Luis Vera,Rosa Muñoz}` |
| `\auspicio{}`  | Funding, optional (one per line with `\\`)   | `\auspicio{Fondecyt 1234567\\ ANID Beca ...}` |
| `\anho{}`      | Year                                         | `\anho{2027}` |

Tips:

- **Several people** in `\guia`, `\coguia` or `\comision`: separate names with
  commas and **no spaces after the commas**.
- **Don't need a line?** Comment it out with `%` (for example `% \coguia{...}`)
  and it disappears from the title page.
- You can use `\tesis`, `\memoria`, or both. The title page prints
  "TESIS PARA OPTAR AL GRADO DE …" and/or "MEMORIA PARA OPTAR AL TÍTULO DE …".

### Step 3 — Write the front pages

Still in `frontmatter.tex`, replace the text inside:

- `\begin{abstract} ... \end{abstract}`: summary in English
- `\begin{resumen} ... \end{resumen}`: summary in Spanish
- `\begin{dedication} ... \end{dedication}`: optional, delete the whole block if you don't want one
- `\begin{acknowledgements} ... \end{acknowledgements}`: thank-yous; delete the
  quotation block at the top if you don't want an epigraph

### Step 4 — The AI-use declaration

Some programmes ask you to declare the use of generative AI. A short note is
printed just before the bibliography.

- **To edit it:** change the text of `\iadeclaration{...}` in `frontmatter.tex`.
- **To remove it:** in `main.tex`, change
  `\printbibliography[prenote=iadeclaration,heading=bibintoc]` to
  `\printbibliography[heading=bibintoc]`.

### Step 5 — Write your chapters

Replace the example text in the files inside `chapters/`. The examples show how
to write equations, figures, tables, theorems and references, so read them once
before deleting them.

---

## 5. Everyday tasks

### Add, remove or rename a chapter

1. Create a new file in `chapters/`, e.g. `chapters/4-new-chapter.tex`.
2. Start it with:
   ```latex
   \chapter{My New Chapter}
   \label{ch:new}
   ```
3. Add it to `main.tex` where you want it to appear:
   ```latex
   \input{chapters/4-new-chapter.tex}
   ```

To remove a chapter, delete (or comment out with `%`) its `\input` line in `main.tex`.

### Add a figure

1. Put the image in `imgs/` (PDF is best for plots; PNG/JPG also work).
2. Insert it:
   ```latex
   \begin{figure}[ht]
       \centering
       \includegraphics[width=0.8\textwidth]{imgs/my-plot.pdf}
       \caption{What the figure shows.}
       \label{fig:my-plot}
   \end{figure}
   ```
3. Refer to it in the text with `\cref{fig:my-plot}` → "Fig. 1.1".

### Add a table

```latex
\begin{table}[ht]
    \centering
    \caption{What the table shows.}   % captions go above tables
    \label{tab:my-table}
    \begin{tabular}{lcc}
        \hline
        Name & Value 1 & Value 2 \\
        \hline
        A & 1.0 & 2.0 \\
        \hline
    \end{tabular}
\end{table}
```

### Refer to equations, sections, figures, tables

Give the item a `\label{...}`, then use `\cref{...}`. It writes the word
for you ("Eq.", "Section", "Fig.", "Table") and makes it clickable:

```latex
As shown in \cref{eq:energy}, ...      % → "As shown in Eq. (1.1), ..."
\Cref{fig:my-plot} shows ...           % capital letter at the start of a sentence
```

A useful habit for labels: `ch:` chapters, `sec:` sections, `eq:` equations,
`fig:` figures, `tab:` tables.

### Cite a reference

1. Add the entry to `references.bib`. You can copy BibTeX from Google Scholar,
   NASA ADS, INSPIRE, or export it from Zotero/Mendeley.
2. Cite it in the text by its key: `\cite{hubble_relation_1929}`.
3. Recompile. Only references you cite appear in the bibliography.

### Add an annex

1. Create a file in `annexes/`, e.g. `annexes/C-annex.tex`, starting with
   `\chapter{Annex Title}`.
2. Add it in `main.tex` inside the `annexes` block:
   ```latex
   \begin{annexes}
       \inputfirstannex{annexes/A-annex.tex}   % the FIRST annex always uses \inputfirstannex
       \input{annexes/B-annex.tex}
       \input{annexes/C-annex.tex}             % the rest use \input
   \end{annexes}
   ```

If you have no annexes at all, delete the whole `\begin{annexes} ... \end{annexes}` block.

### Theorems, definitions and proofs

```latex
\begin{definition} ... \end{definition}
\begin{theo} ... \end{theo}      % Theorem
\begin{lema} ... \end{lema}      % Lemma
\begin{prop} ... \end{prop}      % Proposition
\begin{cor} ... \end{cor}        % Corollary
\begin{proof} ... \end{proof}
```

### Your own shortcuts

Put new commands in `macros.tex`, for example:

```latex
\newcommand{\Msun}{M_\odot}
```

`macros.tex` already defines short names for common letters (`\R` → ℝ,
`\L` → 𝓛, `\H` → 𝓗, …). Delete any you don't want.

### Mark text you still need to fix

```latex
\todo{check this number}
```

This prints the text in blue. Search for `\todo` before submitting.

---

## 6. Options and customisation

### Class options (first line of `main.tex`)

| Option      | Effect |
|-------------|--------|
| `english`   | English headings and captions (omit it for Spanish). |
| `nocontnum` | Theorems, lemmas, propositions and corollaries each get their own numbering (default: they share one counter with definitions). |

Combine options with commas: `\documentclass[english,nocontnum]{thesis}`.

### Different university, faculty or city

The title page defaults to Universidad de Chile, FCFM, Santiago de Chile.
To change them, uncomment and edit these lines at the top of `frontmatter.tex`:

```latex
\universidad{...}
\facultad{...}
\lugar{...}
\logo{imgs/0_Logos/my-logo.pdf}
```

### Page layout

Margins, paragraph spacing and heading styles are set in `thesis.cls`. They follow the
FCFM format, so only change them if your programme asks for something different.

---

## 7. Troubleshooting

| Problem | Likely cause and fix |
|---------|----------------------|
| Citations show as **[?]** or **bold keys**, and the bibliography is missing | Biber hasn't run. Use `latexmk -pdf main.tex`, or run `biber main` between pdflatex runs. On Overleaf, just recompile. |
| References show as **??** | Compile once more; LaTeX needs two passes to resolve references. If it persists, check the `\label`/`\cref` names match exactly. |
| `File 'biblatex.sty' not found` (or `physics.sty`, `tensor.sty`, …) | Your LaTeX installation is missing packages. Install the full distribution (see section 2), or use Overleaf. |
| `Unknown option 'spanish'` | The Spanish language package is missing. Install `babel-spanish` (included in full distributions). |
| Strange errors after a previous failed compile | Delete the temporary files (`latexmk -C`, or on Overleaf: **Logs and output files → Clear cached files**) and compile again. |
| `File 'imgs/...' not found` | Check the file name and folder. Names are case-sensitive and should not contain spaces. |
| Accents or ñ look wrong | Make sure your editor saves files as **UTF-8**. |
| `Undefined control sequence \DeclareUnicodeCharacter` | You are using an old copy of `thesis.cls`. Replace it with the current one, which works with every engine. |

When LaTeX stops with an error, look at the **first** error in the log. Later errors
are usually caused by the first one.

---

## 8. Checklist before you submit

- [ ] All metadata in `frontmatter.tex` is correct (names spelled correctly, with accents).
- [ ] English title (`\title`) and Spanish title (`\titulo`) match.
- [ ] Abstract and resumen are both written.
- [ ] Every example chapter and example text has been replaced or deleted.
- [ ] `imgs/example-figure.pdf` and the example references are removed if unused.
- [ ] No `\todo{...}` left in the text.
- [ ] No `??` or `[?]` anywhere in the PDF.
- [ ] AI-use declaration edited or removed.
- [ ] Your programme's current formatting rules have been checked against the PDF.
