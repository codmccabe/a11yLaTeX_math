# Accessible Lecture Notes Stylesheet - Comprehensive Guide

## Overview

This guide provides complete documentation for creating accessibility-compliant lecture notes using the `lecture-notes-a11y.sty` stylesheet with pdflatex, TikZ, and Asymptote.

**Target Accessibility Level:** PDF/UA-1 (ISO 14289-1:2014) compliant with high WCAG 2.1 coverage.

---

## Table of Contents

1. [Setup and Installation](#setup-and-installation)
2. [Basic Usage](#basic-usage)
3. [Accessibility Best Practices](#accessibility-best-practices)
4. [Mathematical Content](#mathematical-content)
5. [Figures and Graphics](#figures-and-graphics)
6. [Tables](#tables)
7. [Document Structure](#document-structure)
8. [Color and Contrast](#color-and-contrast)
9. [Testing and Validation](#testing-and-validation)
10. [Known Limitations](#known-limitations)
11. [Troubleshooting](#troubleshooting)

---

## Setup and Installation

### Prerequisites

- **LaTeX Distribution:** TeX Live 2025 or later (with all packages updated)
- **Engine:** pdflatex (recommended) or lualatex
- **Additional Tools:** 
  - TikZ and Asymptote (if using graphics)
  - PDF validation tools (PAC, Adobe Acrobat Pro, or similar)

### Installation Steps

1. **Update TeX Live:**
   ```bash
   tlmgr update --all
   ```

2. **Place the Stylesheet:**
   - Copy `lecture-notes-a11y.sty` to your project directory or
   - Install to your texmf-local directory: `~/texmf/tex/latex/local/`

3. **Verify Installation:**
   ```bash
   kpsewhich lecture-notes-a11y.sty
   ```

### Minimal Document Structure

```latex
% CRITICAL: Load pdfmanagement-testphase BEFORE \documentclass
\RequirePackage{pdfmanagement-testphase}

\DocumentMetadata{
  testphase = phase-III,
  pdfstandard = ua-1,
  pdfversion = 1.7,
  lang = en-US
}

\documentclass[11pt]{article}
\usepackage{lecture-notes-a11y}

\title{Your Lecture Title}
\author{Instructor Name}
\date{\today}

\begin{document}
\maketitle

% Your content here

\end{document}
```

---

## Basic Usage

### Document Metadata

Set metadata for PDF/UA-1 compliance:

```latex
\hypersetup{
  pdftitle={Introduction to Linear Algebra - Lecture 1},
  pdfauthor={Dr. Jane Smith},
  pdfsubject={Mathematics},
  pdfkeywords={linear algebra, matrices, systems},
  pdflang={en-US}
}
```

### Lecture-Specific Information

Use the provided commands to set lecture details:

```latex
\lecturedate{February 3, 2025}
\lecturetopic{Lecture 1: Fundamentals}
\lectureauthor{Dr. Jane Smith}
\maketitle
```

### Section and Subsection Markup

Always use semantic heading levels:

```latex
\section{Main Topic}           % <H1>
\subsection{Subtopic}          % <H2>
\subsubsection{Detail}         % <H3>
```

Never use styled text as a substitute for proper headings:

❌ **BAD:**
```latex
{\large\bfseries Main Topic}
```

✅ **GOOD:**
```latex
\section{Main Topic}
```

---

## Accessibility Best Practices

### 1. Semantic Structure

**Rule:** Use proper LaTeX commands for semantic meaning, not just visual appearance.

| Content Type | Command | Why |
|---|---|---|
| Main heading | `\section{...}` | Creates proper <H1> tag |
| Subheading | `\subsection{...}` | Creates proper <H2> tag |
| Emphasis | `\emph{...}` | Semantic emphasis |
| Strong emphasis | `\textbf{...}` | Semantic strong emphasis |
| Code | `\texttt{...}` | Indicates monospace/code |

### 2. Navigation and Links

Provide descriptive link text:

❌ **BAD:**
```latex
For more information, \href{https://example.com}{click here}.
```

✅ **GOOD:**
```latex
For more information, see the \href{https://example.com}{comprehensive 
linear algebra resource guide}.
```

### 3. Reading Order

Ensure logical reading order:
- Top to bottom, left to right
- No complex multi-column layouts that disrupt flow
- Use clear paragraph breaks
- Avoid floating elements that interrupt narrative

### 4. Alternative Text (Alt Text)

Every visual element must have a text alternative:

- **Figures:** Descriptive caption + meaningful alt-text
- **Diagrams:** Textual explanation or description
- **Charts:** Summary of data in text form
- **Decorative images:** Mark as artifacts (not content)

### 5. Don't Rely Solely on Color

Always provide additional cues:

❌ **BAD:**
```latex
The following is \textcolor{red}{important}.
```

✅ **GOOD:**
```latex
The following is \highlightimportant{important}.
% This uses color AND the word "Important"
```

### 6. Proper List Usage

Use semantic list environments:

```latex
% Unordered list
\begin{itemize}
  \item First point
  \item Second point
  \item Third point
\end{itemize}

% Ordered list
\begin{enumerate}
  \item First step
  \item Second step
  \item Third step
\end{enumerate}

% Descriptive list
\begin{description}
  \item[Term 1] Definition or explanation
  \item[Term 2] Definition or explanation
\end{description}
```

Don't manually create lists with `\quad` or indentation.

---

## Mathematical Content

### Equations and Expressions

**Critical Rule:** Always use the proper math environment. Never use inline `$$...$$`.

#### Display Math (Large, Centered)

Use the `equation` or `equation*` environment:

```latex
% Numbered equation (preferred for referencing)
\begin{equation}
  E = mc^2
  \label{eq:einstein}
\end{equation}

% Unnumbered equation
\begin{equation*}
  \int_0^\infty e^{-x^2} \, dx = \frac{\sqrt{\pi}}{2}
\end{equation*}
```

#### Inline Math

Use `$...$` for inline math:

```latex
The quadratic formula is $x = \frac{-b \pm \sqrt{b^2 - 4ac}}{2a}$.
```

#### Multi-line Equations

```latex
\begin{align*}
  (a + b)^2 &= a^2 + 2ab + b^2 \\
  &= a^2 + ab + ab + b^2
\end{align*}
```

### Complex Mathematical Expressions

For very complex expressions, provide descriptive text:

```latex
Consider the characteristic polynomial:

\begin{equation}
  \det(A - \lambda I) = \lambda^3 - 6\lambda^2 + 11\lambda - 6
  \label{eq:char-poly}
\end{equation}

This factors as:
\begin{equation*}
  (\lambda - 1)(\lambda - 2)(\lambda - 3) = 0
\end{equation*}

so the eigenvalues are $\lambda_1 = 1$, $\lambda_2 = 2$, and $\lambda_3 = 3$.
```

### Theorem Environments

Use provided semantic environments:

```latex
\begin{theorem}
  (Fundamental Theorem of Calculus)
  If $f$ is continuous on $[a,b]$ and $F$ is an antiderivative of $f$, then
  \begin{equation*}
    \int_a^b f(x) \, dx = F(b) - F(a)
  \end{equation*}
\end{theorem}

\begin{proof}
  The proof follows from the Mean Value Theorem...
\end{proof}

\begin{example}
  Let $f(x) = x^2$. Then $F(x) = \frac{x^3}{3}$ is an antiderivative.
\end{example}
```

---

## Figures and Graphics

### Using TikZ

**Important:** Always provide descriptive captions for TikZ diagrams.

#### Basic TikZ Figure

```latex
\begin{figure}[H]
  \centering
  
  \begin{tikzpicture}[scale=1.5]
    % Draw coordinate axes
    \draw[->] (-0.5, 0) -- (3, 0) node[right] {$x$};
    \draw[->] (0, -0.5) -- (0, 3) node[above] {$y$};
    
    % Draw points and lines
    \draw[blue, thick] (0,0) -- (2,2);
    \draw[red, thick] (0,2) -- (2,0);
    
    % Mark intersection
    \fill[black] (1,1) circle (2pt);
    \node[above right] at (1,1) {$(1,1)$};
  \end{tikzpicture}
  
  \caption{The intersection of two lines $y = x$ (blue) and $y = 2-x$ (red) 
  at point $(1,1)$.}
  \label{fig:line-intersection}
\end{figure}
```

#### Using the Accessible Figure Helper

```latex
\accessiblegraphic[width=0.8\textwidth]{path/to/image.pdf}{
  A scatter plot showing the correlation between study hours and exam scores,
  with a linear regression line fitted through the data points. The regression
  line has a positive slope, indicating a positive correlation.
}
```

### Using Asymptote

Asymptote graphics should be pre-compiled or embedded with clear captions:

```latex
\begin{figure}[H]
  \centering
  \includegraphics[width=0.7\textwidth]{3d-function.pdf}
  \caption{Three-dimensional surface plot of $z = \sin(x) \cos(y)$ for 
  $x, y \in [-\pi, \pi]$. The surface oscillates between $-1$ and $1$ with
  saddle points at the origin and the four quadrant corners.}
  \label{fig:3d-surface}
\end{figure}
```

### Decorative vs. Informative Images

**Decorative images** (logos, background elements):

```latex
% Mark as artifact if using tagpdf
\tagstructbegin{tag=Artifact}
  \includegraphics[width=2cm]{logo.pdf}
\tagstructend
```

**Informative images** (diagrams, charts):

```latex
\begin{figure}[H]
  \centering
  \includegraphics[width=0.7\textwidth,alt={Bar chart showing enrollment 
  by major: Engineering (45%), Science (30%), Business (20%), Other (5%)}]{enrollment.pdf}
  \caption{Enrollment by major for the 2024-2025 academic year.}
\end{figure}
```

### Alt-Text Guidelines

Write alt-text that:

1. **Is concise** (typically 1-2 sentences)
2. **Conveys the essential information** (not just "Graph of function")
3. **Includes labels and legends** (axis labels, color meanings)
4. **Describes trends, not just existence** ("showing exponential growth" vs. "line going up")

---

## Tables

### Basic Accessible Table

```latex
\begin{table}[H]
  \centering
  \caption{Comparison of matrix operations and their properties.}
  \label{tab:matrix-ops}
  
  \begin{tabular}{llc}
    \toprule
    \textbf{Operation} & \textbf{Notation} & \textbf{Commutative} \\
    \midrule
    Addition & $A + B$ & Yes \\
    Multiplication & $AB$ & No \\
    Scalar multiplication & $cA$ & Yes \\
    Transpose & $A^T$ & N/A \\
    \bottomrule
  \end{tabular}
\end{table}
```

### Complex Tables

For tables with row and column headers:

```latex
\begin{table}[H]
  \centering
  \caption{Student performance by department and semester.}
  \label{tab:performance}
  
  \begin{tabular}{l|cc|c}
    \toprule
    \textbf{Department} & \textbf{Fall 2024} & \textbf{Spring 2025} 
    & \textbf{Average} \\
    \midrule
    Engineering & 3.45 & 3.52 & 3.49 \\
    Science & 3.38 & 3.41 & 3.40 \\
    Business & 3.22 & 3.28 & 3.25 \\
    \bottomrule
  \end{tabular}
\end{table}
```

### Table Best Practices

- **Always provide descriptive captions**
- **Use proper header markup** (`\textbf{...}` at minimum)
- **Keep tables simple and logical**
- **Avoid extremely wide or tall tables** (break into multiple tables if needed)
- **Explain what the data represents**

---

## Document Structure

### Proper Heading Hierarchy

Create a logical outline structure:

```latex
\section{Linear Algebra}              % Level 1
  \subsection{Systems of Equations}   % Level 2
    \subsubsection{Substitution}      % Level 3

  \subsection{Matrices}               % Back to Level 2
    \subsubsection{Operations}        % Level 3
```

### Table of Contents

The package automatically generates proper TOC tags:

```latex
\tableofcontents  % Automatically tagged as TOC
\newpage
```

### Cross-References

Use labels and references for navigation:

```latex
\section{Key Theorems}
\label{sec:theorems}

As discussed in Section~\ref{sec:theorems}, the following theorem is fundamental.

\begin{equation}
  E = mc^2
  \label{eq:einstein}
\end{equation}

Equation~\eqref{eq:einstein} is Einstein's mass-energy equivalence.
```

---

## Color and Contrast

### Accessible Color Palette

The stylesheet provides WCAG AA compliant colors:

```latex
\textcolor{a11y-primary}{Primary content}      % Dark blue (0, 51, 102)
\textcolor{a11y-accent}{Highlighted text}     % Dark orange (204, 51, 0)
\textcolor{a11y-success}{Correct answer}      % Dark green (0, 102, 51)
\textcolor{a11y-warning}{Warning message}     % Dark brown (153, 102, 0)
\textcolor{a11y-danger}{Important note}       % Dark red (153, 0, 0)
```

### Highlighting with Semantic Meaning

❌ **BAD:**
```latex
This is \textcolor{red}{very important}.
```

✅ **GOOD:**
```latex
\highlightimportant{This is very important.}
```

### Contrast Ratios

Minimum requirements:
- **Text:** 4.5:1 contrast ratio (WCAG AA)
- **Large text (18pt+):** 3:1 contrast ratio
- **UI components:** 3:1 contrast ratio

---

## Testing and Validation

### 1. Automated Validation

#### Using PAC (Free)

```bash
# Download from https://www.access-for-all.ch/en/
pac lecture-notes.pdf
```

#### Using Adobe Acrobat Pro

1. File → Properties → Security
2. Tools → Prepare for Accessibility → Accessibility Check
3. Review "Tagged PDF" status

### 2. Screen Reader Testing

#### NVDA (Windows - Free)

```bash
# Download from https://www.nvaccess.org/
# Test reading order and alt-text
```

#### Testing Checklist

- [ ] Document title is properly set
- [ ] Headings are nested correctly (no skipped levels)
- [ ] All figures have alt-text
- [ ] Table headers are properly marked
- [ ] Reading order makes sense when listening
- [ ] No important information is conveyed by color alone
- [ ] Links have descriptive text
- [ ] All equations are properly formatted

### 3. Manual Review

Read the PDF cover-to-cover:

1. **Print it out** - Check for visual hierarchy and clarity
2. **Listen to it** - Use NVDA or similar to hear the reading order
3. **Check links** - Verify they're descriptive
4. **Review figures** - Ensure captions and alt-text are complete

### 4. Validation Tools

| Tool | Purpose | Cost |
|------|---------|------|
| PAC (PDF Accessibility Checker) | Automated PDF/UA-1 validation | Free |
| Adobe Acrobat Pro | Full remediation and validation | Paid ($182/year) |
| NVDA | Screen reader testing | Free |
| JAWS | Screen reader testing | Paid ($90 one-time) |
| Equidox | PDF validation and remediation | Paid |

---

## Known Limitations

### Current LaTeX Limitations

1. **Mathematics Accessibility:**
   - LaTeX produces visual math, not MathML
   - Complex equations may not be fully accessible
   - Screen readers read literal LaTeX syntax
   - **Workaround:** Provide text descriptions of complex expressions

2. **Asymptote Graphics:**
   - Embedded graphics may not be tagged automatically
   - **Workaround:** Pre-compile and include with alt-text

3. **Custom Commands:**
   - New packages may not integrate with tagpdf
   - **Workaround:** Test thoroughly and validate output

4. **Reading Order:**
   - Multi-column layouts may have incorrect reading order
   - **Workaround:** Use single-column layout (default)

5. **Page Headers/Footers:**
   - May not be included in reading order
   - **Workaround:** Use minimal headers/footers or include essential info in body

### Recommended Alternatives

For maximum accessibility, consider:

- **HTML + MathJax:** Better math accessibility via JavaScript
- **LaTeXML → HTML + MathML:** Conversion tool with strong math support
- **Pandoc:** Convert to HTML/EPUB with better semantic structure

---

## Troubleshooting

### Compilation Errors

#### Error: "Undefined control sequence \DocumentMetadata"

**Solution:** Make sure `pdfmanagement-testphase` is loaded BEFORE `\documentclass`.

#### Error: "Package tagpdf error: ..."

**Solution:** 
1. Ensure TeX Live 2025 is installed: `tex --version`
2. Update all packages: `tlmgr update --all`
3. Check for conflicting packages being loaded after `tagpdf`

#### Warning: "Pdfmanagement not active"

**Solution:** This is not always an error. Check if the PDF is properly tagged by validating with PAC.

### PDF Validation Issues

#### "Document is not tagged"

**Solution:** Verify that `pdfmanagement-testphase` is loaded with correct options.

#### "Missing alt-text for image"

**Solution:** 
```latex
% Use the alt parameter in includegraphics
\includegraphics[width=5cm,alt={Detailed description}]{image.pdf}

% Or use wrapper command
\accessiblegraphic[options]{image.pdf}{Description}
```

#### "Table headers not marked"

**Solution:** Ensure first row uses `\textbf{}` and consider explicit column headers.

### File Size Issues

Large tagged PDFs can occur if:

1. **Compression disabled:** Enable in preamble:
   ```latex
   \pdfcompresslevel=9
   \pdfobjcompresslevel=3
   ```

2. **Package load order:** Load `tagpdf` early with `\RequirePackage`

3. **Excessive graphics:** Pre-compile graphics or use vector formats (PDF, EPS)

### Screen Reader Issues

#### Math not reading correctly

**Cause:** LaTeX math syntax is being read literally
**Solution:** Provide text descriptions:

```latex
The solution is $x = 2$ (read as: x equals two).
```

#### Wrong reading order

**Cause:** Floating figures or multi-column layout
**Solution:** Use `[H]` float position and avoid complex layouts

#### Missing content in reading order

**Cause:** Content in headers, footers, or sidebars
**Solution:** Include essential info in main body text

---

## Examples and Templates

See the included files:

- **`lecture-notes-template.tex`** - Complete working template
- **`lecture-notes-a11y.sty`** - Full stylesheet with documentation

---

## Compliance Standards

This stylesheet is designed to comply with:

- **PDF/UA-1** (ISO 14289-1:2014) - Universal Accessibility for PDF
- **WCAG 2.1 Level AA** - Web Content Accessibility Guidelines
- **Section 508** - U.S. Federal accessibility standards
- **AODA** (Ontario Accessibility Accomodation Act)

---

## Additional Resources

### Official Documentation

- [TeX Users Group - Accessibility](https://www.tug.org/twg/accessibility/)
- [Overleaf - Tagged PDF Guide](https://www.overleaf.com/learn/latex/An_introduction_to_tagged_PDF_files%3A_internals_and_the_challenges_of_accessibility)
- [LaTeX Project - Tagging Project](https://latex3.github.io/tagging-project/)

### Accessibility Standards

- [PDF/UA-1 Standard](https://www.iso.org/standard/64599.html)
- [WCAG 2.1 Guidelines](https://www.w3.org/WAI/WCAG21/quickref/)
- [PDF Association - Well-Tagged PDF](https://pdfa.org/)

### Tools and Utilities

- [PAC - PDF Accessibility Checker](https://www.access-for-all.ch/en/)
- [NVDA Screen Reader](https://www.nvaccess.org/)
- [PDF Accessibility Checker](https://pdfua.pdfa.org/checker/)

### Research and Further Reading

- University of Kent - Physics Quantum Materials: [LaTeX Accessibility Updates](https://research.kent.ac.uk/pqm/2025/10/20/latex-accessibility-updates/)
- Michigan State University Libraries: [LaTeX Accessibility Guide](https://libguides.lib.msu.edu/c.php?g=995742&p=8207771)
- IEEE Vis: [Making PDFs Accessible](https://ieeevis.org/year/2024/info/call-participation/make-pdf-accessible)

---

## Support and Feedback

If you encounter issues or have suggestions:

1. **Check this guide** for troubleshooting
2. **Test with PAC** or similar validator
3. **Consult the TeX Stack Exchange** with specific error messages
4. **Contact your institution's accessibility office**

---

**Last Updated:** February 3, 2025
**Version:** 1.0
**License:** MIT (same as stylesheet)