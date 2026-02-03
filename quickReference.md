# Accessible Lecture Notes - Quick Reference Card

## Document Setup (CRITICAL)

```latex
\RequirePackage{pdfmanagement-testphase}
\DocumentMetadata{
  testphase = phase-III,
  pdfstandard = ua-1,
  pdfversion = 1.7,
  lang = en-US
}
\documentclass[11pt]{article}
\usepackage{lecture-notes-a11y}
```

---

## Structure & Headings

| DO ✅ | DON'T ❌ |
|-------|---------|
| `\section{Title}` | `{\large\bfseries Title}` |
| `\subsection{Subtitle}` | `{\large Title}` |
| Proper nesting (1→2→3) | Skip heading levels |
| Meaningful names | "Section 1" |

---

## Mathematics

| DO ✅ | DON'T ❌ |
|-------|---------|
| `\begin{equation} ... \end{equation}` | `$$ ... $$` |
| `\[ ... \]` for display math | Inline `$...$` for complex math |
| Label important equations | Unnumbered equations |
| Add text descriptions | Math without context |

**Template:**
```latex
\begin{equation}
  f(x) = x^2 + 2x + 1 = (x+1)^2
  \label{eq:example}
\end{equation}

This factors as $(x+1)^2$.
```

---

## Figures & Graphics

| DO ✅ | DON'T ❌ |
|-------|---------|
| `\includegraphics[alt={...}]{...}` | No alt-text |
| Descriptive captions | "Figure 1" |
| `\caption{...}` | Missing captions |
| TikZ with captions | Unlabeled diagrams |
| Pre-compiled graphics | Embedded code |

**Pattern:**
```latex
\begin{figure}[H]
  \centering
  \includegraphics[width=0.8\textwidth,
    alt={Description of what the image shows}]{image.pdf}
  \caption{Meaningful caption explaining the figure's purpose.}
  \label{fig:name}
\end{figure}
```

---

## Tables

| DO ✅ | DON'T ❌ |
|-------|---------|
| Proper headers (`\textbf{}`) | No header row |
| `\caption{}` + `\label{}` | Unlabeled table |
| Simple structure | Complex nesting |
| `\toprule`, `\midrule`, `\bottomrule` | No rules or gridlines |

**Template:**
```latex
\begin{table}[H]
  \centering
  \caption{Brief title explaining the data.}
  \begin{tabular}{ll}
    \toprule
    \textbf{Header 1} & \textbf{Header 2} \\
    \midrule
    Row 1 & Data \\
    Row 2 & Data \\
    \bottomrule
  \end{tabular}
\end{table}
```

---

## Lists

| DO ✅ | DON'T ❌ |
|-------|---------|
| `\begin{itemize}...` | Tab/indent manually |
| `\begin{enumerate}...` | Styled text for lists |
| `\begin{description}...` | Bullet characters typed |
| Semantic environments | Custom list commands |

**Template:**
```latex
\begin{enumerate}
  \item First step
  \item Second step
  \item Third step
\end{enumerate}
```

---

## Links & References

| DO ✅ | DON'T ❌ |
|-------|---------|
| `\href{url}{descriptive text}` | `\href{url}{click here}` |
| `See Section~\ref{sec:name}` | "See above" |
| `\eqref{eq:name}` for equations | "the equation on page X" |
| Internal cross-references | Page number references |

**Examples:**
```latex
% BAD
For more info, \href{https://example.com}{click here}.

% GOOD
For more info, see the \href{https://example.com}{comprehensive 
guide to linear algebra}.

% GOOD
See Equation~\eqref{eq:einstein} for Einstein's mass-energy relation.
```

---

## Color Usage

| DO ✅ | DON'T ❌ |
|-------|---------|
| Color + text markers | Color alone |
| `\highlightimportant{...}` | `\textcolor{red}{...}` |
| Use defined palette | Arbitrary colors |
| High contrast (4.5:1) | Low contrast colors |

**Template:**
```latex
\highlightimportant{This is important.}

% Uses color + "Important" label + high contrast
```

**Color Palette:**
- `a11y-primary` (Dark blue)
- `a11y-accent` (Dark orange)
- `a11y-success` (Dark green)
- `a11y-warning` (Dark brown)
- `a11y-danger` (Dark red)

---

## Semantic Environments

```latex
% Definitions
\begin{definition}
  Term: definition or explanation
\end{definition}

% Examples
\begin{example}
  Concrete demonstration of the concept
\end{example}

% Theorems
\begin{theorem}
  Mathematical statement
\end{theorem}

% Proofs
\begin{proof}
  Proof steps
\end{proof}

% Remarks
\begin{remark}
  Additional clarification
\end{remark}
```

---

## TikZ Best Practices

```latex
% ALWAYS provide a meaningful caption

\begin{figure}[H]
  \centering
  \begin{tikzpicture}
    % Your TikZ code
  \end{tikzpicture}
  \caption{Clear explanation of what the diagram shows 
           and what the different elements represent.}
\end{figure}
```

**Guidelines:**
- Label all axes and key points
- Use high-contrast colors
- Keep diagrams simple and focused
- Provide complete text description in caption

---

## Asymptote Best Practices

```latex
% Pre-compile or embed with alt-text

\begin{figure}[H]
  \centering
  \includegraphics[width=0.7\textwidth,
    alt={Detailed description of the 3D object}]{asymptote-output.pdf}
  \caption{Full explanation of what the graphic shows.}
\end{figure}
```

**Guidelines:**
- Always include descriptive caption
- Ensure output is in PDF format
- Mark decorative graphics as artifacts
- Provide enough detail for understanding via alt-text

---

## Document Metadata

```latex
\hypersetup{
  pdftitle={Course Name - Lecture Topic},
  pdfauthor={Instructor Name},
  pdfsubject={Subject Area},
  pdfkeywords={keyword1, keyword2, keyword3},
  pdflang={en-US}
}
```

---

## Testing Checklist

- [ ] Document compiles without errors or warnings
- [ ] PDF is tagged (validate with PAC or Adobe Acrobat)
- [ ] All figures have meaningful alt-text
- [ ] All table headers are marked as headers
- [ ] No skipped heading levels
- [ ] Links have descriptive text
- [ ] No color-only information conveyance
- [ ] Equations use proper `equation` environment
- [ ] Reading order is logical (validate with screen reader)
- [ ] File size is reasonable (not excessively large)
- [ ] PDF opens with correct language set
- [ ] Cross-references work correctly

---

## Common Commands Quick Ref

```latex
% Math
\inlinemath{x = 2}              % Semantic inline math
\begin{equation} ... \end{equation}    % Display math

% Figures
\accessiblegraphic[opts]{file}{alt}    % Quick accessible figure

% Highlighting
\highlightimportant{text}       % Important content marker

% Lists
\begin{itemize} ... \end{itemize}      % Unordered list
\begin{enumerate} ... \end{enumerate}  % Ordered list

% References
\label{name}                    % Create reference point
\ref{name}                      % Reference section/figure
\eqref{name}                    % Reference equation

% Metadata
\lecturedate{date}              % Set lecture date
\lecturetopic{topic}            % Set lecture topic
\lectureauthor{name}            % Set instructor name
```

---

## Validation Tools

| Tool | Use Case | Cost |
|------|----------|------|
| **PAC** | PDF/UA-1 validation | Free |
| **NVDA** | Screen reader testing | Free |
| **Adobe Acrobat Pro** | Advanced validation + repair | Paid |
| **JAWS** | Screen reader testing | Paid |

---

## Compilation

```bash
# Standard compilation
pdflatex lecture-notes.tex

# With bibliography
pdflatex lecture-notes.tex
bibtex lecture-notes.aux
pdflatex lecture-notes.tex
pdflatex lecture-notes.tex

# Verify tagging
pdflatex lecture-notes.tex
# Then validate with PAC or Adobe
```

---

## Resources

- **Full Guide:** See `ACCESSIBILITY_GUIDE.md`
- **Template:** See `lecture-notes-template.tex`
- **Stylesheet:** `lecture-notes-a11y.sty`

---

**Accessibility Goal:** PDF/UA-1 compliant with WCAG 2.1 Level AA coverage

**Key Principle:** Semantic structure for meaning, not just visual appearance