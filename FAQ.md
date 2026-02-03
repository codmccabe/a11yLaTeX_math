# Accessible LaTeX Lecture Notes - FAQ & Troubleshooting

## Installation & Setup

### Q: I'm getting "Package pdfmanagement-testphase not found"

**A:** You need TeX Live 2024 or later with all packages updated.

```bash
# Check your TeX Live version
tex --version

# Update all packages (required!)
tlmgr update --all
```

If still failing:
```bash
# Install the package directly
tlmgr install pdfmanagement-testphase

# Then update everything
tlmgr update --all
```

---

### Q: Which LaTeX engine should I use?

**A:** Use **pdflatex** for maximum compatibility. LuaTeX also works but isn't necessary for PDF/UA-1.

```bash
pdflatex lecture-notes.tex
```

Both engines work with the stylesheet, but pdflatex is more stable with accessibility features.

---

### Q: Should I use tagpdf in addition to pdfmanagement-testphase?

**A:** For **basic accessibility**, pdfmanagement-testphase alone is sufficient.

Use **tagpdf** only if you need:
- Manual control over tagging
- Fine-grained alt-text control for complex diagrams
- Experimental features

```latex
% Basic approach (recommended)
\DocumentMetadata{testphase = phase-III, ...}

% Advanced approach (optional)
\usepackage[mode=generic]{tagpdf}
\tagpdfsetup{activate-all}
```

---

## Document Structure

### Q: Can I use `{\large\bfseries Title}` instead of `\section{}`?

**A:** **No.** This breaks accessibility because screen readers won't recognize it as a heading.

❌ **Bad:**
```latex
{\large\bfseries Chapter One}
Lorem ipsum...
```

✅ **Good:**
```latex
\section{Chapter One}
Lorem ipsum...
```

Screen readers depend on semantic structure, not visual formatting.

---

### Q: What if I want a heading but don't want it numbered?

**A:** Use the starred version:

```latex
\section*{Unnumbered Section}
\subsection*{Unnumbered Subsection}

% To add to TOC without numbering:
\addcontentsline{toc}{section}{Unnumbered Section}
\section*{Unnumbered Section}
```

---

### Q: Can I skip heading levels (e.g., `\section` then `\subsubsection`)?

**A:** **Technically yes, but don't.** This confuses screen readers and violates accessibility standards.

❌ **Bad:**
```latex
\section{Main Topic}
\subsubsection{Detail}      % Skipped \subsection!
```

✅ **Good:**
```latex
\section{Main Topic}
\subsection{Detail Category}
\subsubsection{Specific Detail}
```

If you don't want visual numbering for the middle level, use:

```latex
\section{Main Topic}
\subsection*{Detail Category}
\subsubsection{Specific Detail}
```

---

## Mathematics

### Q: Why shouldn't I use `$$...$$` for math?

**A:** The `$$...$$` syntax:
1. Doesn't work reliably with accessibility tagging
2. Isn't marked as math in the PDF structure
3. Creates reading order problems

✅ **Always use:**
```latex
\[ ... \]              % For display math
$...$ or \(...\)       % For inline math
\begin{equation}...\end{equation}
\begin{align*}...\end{align*}
```

---

### Q: How do I make complex equations accessible?

**A:** Combine the equation with a text description:

❌ **Bad:**
```latex
\begin{equation}
  f(x) = \frac{-b \pm \sqrt{b^2 - 4ac}}{2a}
\end{equation}
```

✅ **Good:**
```latex
The quadratic formula is:

\begin{equation}
  x = \frac{-b \pm \sqrt{b^2 - 4ac}}{2a}
  \label{eq:quadratic}
\end{equation}

where $a$, $b$, and $c$ are the coefficients of the quadratic equation
$ax^2 + bx + c = 0$, and $x$ represents the two solutions.
```

For very complex expressions, provide full verbal description:

```latex
Consider the characteristic polynomial of the matrix $A$:

\begin{equation}
  \det(A - \lambda I) = \lambda^3 - 6\lambda^2 + 11\lambda - 6
\end{equation}

This is a cubic polynomial in $\lambda$. Setting it equal to zero gives
us the eigenvalues: $\lambda = 1, 2, 3$.
```

---

### Q: Can I use inline math with `\(...\)`?

**A:** Yes, it's equivalent to `$...$` but more robust:

```latex
The solution is \(x = 2\).    % Same as: The solution is $x = 2$.
```

Both work, but consistency matters. Choose one style and stick with it.

---

## Figures & Graphics

### Q: How do I add alt-text to images?

**A:** Use the `alt` parameter in `\includegraphics`:

```latex
\includegraphics[width=5cm, alt={Description of image}]{image.pdf}
```

Or use the helper command:

```latex
\accessiblegraphic[width=0.8\textwidth]{image.pdf}{
  Alt text describing what the image shows in detail
}
```

---

### Q: What makes good alt-text?

**A:** Good alt-text:

| Characteristic | Example |
|---|---|
| **Concise** | 1-2 sentences typically |
| **Describes content** | Not just "graph" or "chart" |
| **Includes labels** | Axis names, legend items |
| **Describes trends** | "Exponential growth" not just "rising line" |
| **Omits "image of"** | Start with the content, not "image of" |

### Examples:

❌ **Bad:**
- "Figure 1"
- "Graph of data"
- "Image of a chart"

✅ **Good:**
- "Bar chart comparing sales by quarter: Q1 ($100k), Q2 ($150k), Q3 ($180k), Q4 ($200k), showing steady growth throughout the year."
- "Scatter plot with positive correlation between study hours (x-axis, 0-10) and exam scores (y-axis, 50-100). Linear regression line has slope approximately 5 points per hour studied."

---

### Q: What if my figure is purely decorative?

**A:** Mark it as an artifact:

```latex
\tagstructbegin{tag=Artifact}
  \includegraphics[width=2cm]{decorative-logo.png}
\tagstructend
```

Or use:

```latex
\includegraphics[width=2cm, alt={}]{decorative-logo.png}
```

---

### Q: How do I include TikZ diagrams accessibly?

**A:** Always provide a comprehensive caption:

```latex
\begin{figure}[H]
  \centering
  \begin{tikzpicture}
    % TikZ code here
  \end{tikzpicture}
  \caption{Cartesian coordinate system showing the intersection of two lines:
  $y = x$ (in blue) and $y = 2 - x$ (in red). The lines intersect at the
  point $(1, 1)$, marked with a black dot.}
  \label{fig:line-intersection}
\end{figure}
```

---

### Q: Can I use Asymptote for 3D graphics?

**A:** Yes, but pre-compile to PDF and include with alt-text:

```latex
% In your document:
\begin{figure}[H]
  \centering
  \includegraphics[width=0.7\textwidth,
    alt={3D surface plot of z = sin(x)cos(y) showing oscillating surface
    with peaks at (0,0), (±π, ±π) and valleys at (±π/2, ±π/2)}]{
    3d-function.pdf}
  \caption{Three-dimensional visualization of $z = \sin(x)\cos(y)$
  for $x, y \in [-\pi, \pi]$}
\end{figure}
```

---

## Tables

### Q: How do I create accessible tables?

**A:** Always use:
1. Clear headers with `\textbf{}`
2. Meaningful caption with `\caption{}`
3. Proper structure with `\toprule`, `\midrule`, `\bottomrule`

```latex
\begin{table}[H]
  \centering
  \caption{Semester GPA by class standing}
  \label{tab:gpa}
  \begin{tabular}{lcc}
    \toprule
    \textbf{Class} & \textbf{Fall 2024} & \textbf{Spring 2025} \\
    \midrule
    Freshman & 3.2 & 3.3 \\
    Sophomore & 3.4 & 3.5 \\
    Junior & 3.6 & 3.7 \\
    \bottomrule
  \end{tabular}
\end{table}
```

---

### Q: What about tables with both row and column headers?

**A:** Ensure both headers are clearly marked:

```latex
\begin{table}[H]
  \centering
  \caption{Student enrollment by department and semester}
  \begin{tabular}{l|cc|c}
    \toprule
    \textbf{Department} & \textbf{Fall} & \textbf{Spring} & \textbf{Total} \\
    \midrule
    Engineering & 450 & 475 & 925 \\
    Science & 380 & 390 & 770 \\
    Business & 320 & 330 & 650 \\
    \bottomrule
  \end{tabular}
\end{table}
```

---

### Q: Can I create complex nested tables?

**A:** Not recommended for accessibility. If necessary:
1. Break into multiple simple tables
2. Or convert to text description

❌ **Bad:**
```latex
% Nested tables
\begin{tabular}{|c|c|}
  \hline
  Column 1 & \begin{tabular}{|c|} Nested \\ Table \end{tabular} \\
  \hline
\end{tabular}
```

✅ **Good:**
```latex
% Multiple simple tables with headers
\begin{table}[H]
  \centering
  \caption{Year 1 Results}
  \begin{tabular}{lc}
    \toprule
    \textbf{Metric} & \textbf{Value} \\
    \midrule
    Revenue & \$1.2M \\
    \bottomrule
  \end{tabular}
\end{table}

\begin{table}[H]
  \centering
  \caption{Year 2 Results}
  \begin{tabular}{lc}
    \toprule
    \textbf{Metric} & \textbf{Value} \\
    \midrule
    Revenue & \$1.5M \\
    \bottomrule
  \end{tabular}
\end{table}
```

---

## Colors & Contrast

### Q: Can I use any colors I want?

**A:** No. Maintain WCAG AA contrast ratios:
- **Text:** 4.5:1 minimum
- **Large text (18pt+):** 3:1 minimum
- **UI elements:** 3:1 minimum

❌ **Bad:**
```latex
\textcolor{lightblue}{Important text}  % Poor contrast
```

✅ **Good:**
```latex
\highlightimportant{Important text}    % WCAG AA compliant
```

Use the provided color palette:
```latex
\textcolor{a11y-primary}{Primary}      % Dark blue
\textcolor{a11y-accent}{Accented}      % Dark orange
\textcolor{a11y-success}{Success}      % Dark green
```

---

### Q: Can I rely on color alone to convey information?

**A:** **No.** Always add text or other visual markers:

❌ **Bad:**
```latex
The values in \textcolor{red}{red} are errors.
The values in \textcolor{green}{green} are correct.
```

✅ **Good:**
```latex
The values marked with ✗ (shown in red) are errors.
The values marked with ✓ (shown in green) are correct.
```

Or better:
```latex
\textbf{Errors:} The following values are incorrect: ...
\textbf{Correct:} The following values are correct: ...
```

---

## Testing & Validation

### Q: How do I test if my PDF is accessible?

**A:** Use multiple methods:

1. **PAC (PDF Accessibility Checker)** - Free automated tool
   - Download from https://www.access-for-all.ch/en/
   - Run against your PDF

2. **NVDA Screen Reader** - Free screen reader
   - Download from https://www.nvaccess.org/
   - Listen to your PDF being read

3. **Adobe Acrobat Pro** - Paid but comprehensive
   - Tools → Prepare for Accessibility → Accessibility Check

4. **Manual Review** - Always do this
   - Print and read
   - Check visual hierarchy
   - Verify all links work

---

### Q: What does "Document is not tagged" mean?

**A:** The PDF doesn't have proper semantic structure. Check:

1. Is `pdfmanagement-testphase` loaded BEFORE `\documentclass`?
   ```latex
   \RequirePackage{pdfmanagement-testphase}
   \DocumentMetadata{testphase = phase-III, ...}
   \documentclass{...}
   ```

2. Is TeX Live 2025+ installed?
   ```bash
   tex --version
   ```

3. Did you use `\section{}` for headings? (Not `{\large ...}`)

4. Are all packages updated?
   ```bash
   tlmgr update --all
   ```

---

### Q: PAC says "Missing alt-text" but I added it. Why?

**A:** Alt-text might not be reaching the PDF. Verify:

1. **Using `includegraphics` with `alt` parameter:**
   ```latex
   \includegraphics[width=5cm,alt={Your description}]{image.pdf}
   ```

2. **Or using the helper command:**
   ```latex
   \accessiblegraphic[width=5cm]{image.pdf}{Your description}
   ```

3. **Re-compile completely:**
   ```bash
   rm -f *.aux *.log *.pdf
   pdflatex lecture-notes.tex
   ```

4. **Validate again with PAC**

---

### Q: How do I test with NVDA?

**A:** Basic NVDA testing:

1. Install NVDA from https://www.nvaccess.org/
2. Open your PDF in Adobe Reader
3. Start NVDA (Ctrl+Alt+N)
4. Press Insert+Down Arrow to read from cursor
5. Press H to navigate to next heading
6. Check that:
   - Headings are in correct order
   - Alt-text is read for figures
   - Math is readable (will sound like LaTeX code)
   - Links have descriptive text

---

## Performance & File Size

### Q: Why is my PDF so large?

**A:** Accessibility tagging adds 10-30% to file size. To minimize:

1. **Load tagpdf early** (in `\RequirePackage`):
   ```latex
   \RequirePackage{tagpdf}
   ```

2. **Enable compression:**
   ```latex
   \pdfcompresslevel=9
   \pdfobjcompresslevel=3
   ```

3. **Use vector graphics** (PDF, EPS, not PNG/JPEG)

4. **Check package load order** - loading tagpdf late causes bloat

Example minimal preamble:
```latex
\RequirePackage{pdfmanagement-testphase}
\RequirePackage{tagpdf}

\DocumentMetadata{
  testphase = phase-III,
  pdfstandard = ua-1,
  pdfversion = 1.7,
  lang = en-US
}

\pdfcompresslevel=9
\pdfobjcompresslevel=3

\documentclass[11pt]{article}
\usepackage{lecture-notes-a11y}
```

---

### Q: How large should my PDF be?

**A:** With accessibility features:
- 10-20 pages, mostly text: 500KB - 2MB
- With many high-res images: 5-20MB+
- Excessive size (>50MB): investigate package load order

---

## Advanced Topics

### Q: Can I create custom semantic elements?

**A:** Yes, using `tagpdf` if needed:

```latex
\usepackage[mode=generic]{tagpdf}

% Mark content as important
\tagstructbegin{tag=Strong}
\tagmcbegin{tag=Strong}
This is very important
\tagmcend
\tagstructend
```

However, use semantic environments (theorem, example, etc.) from the stylesheet first.

---

### Q: How do I handle footnotes accessibly?

**A:** Footnotes are automatically tagged, but use sparingly:

```latex
This is text with a footnote\footnote{The note goes here}.
```

Better practice: Include content in the main text where possible.

---

### Q: Can I create a PDF/A-compliant file?

**A:** PDF/A and PDF/UA are different standards:
- **PDF/UA:** Accessibility (what we want)
- **PDF/A:** Long-term archival

To target both, use `pdfstandard=ua-1`:

```latex
\DocumentMetadata{
  pdfstandard = ua-1,  % Universal Accessibility
  pdfversion = 1.7
}
```

Note: Full PDF/A-3u compliance requires additional setup beyond the scope of this guide.

---

## Common Error Messages

### "Undefined control sequence \DocumentMetadata"

**Cause:** `pdfmanagement-testphase` not loaded before `\documentclass`

**Fix:**
```latex
% Move this BEFORE \documentclass
\RequirePackage{pdfmanagement-testphase}
\DocumentMetadata{...}
\documentclass{...}
```

---

### "Package tagpdf error: Can't ..."

**Cause:** Conflicting package load order or old TeX Live version

**Fix:**
1. Update: `tlmgr update --all`
2. Load tagpdf with `\RequirePackage` before `\documentclass`
3. Check TeX Live version: `tex --version` (must be 2025+)

---

### "Warning: Not a valid color!"

**Cause:** Using undefined color name

**Fix:** Use defined colors from stylesheet:
```latex
\textcolor{a11y-primary}{text}    % OK
\textcolor{blue}{text}            % Not guaranteed
\textcolor{a11y-danger}{text}     % OK
```

---

## When to Seek Help

- **TeX Stack Exchange:** For LaTeX compilation issues
- **Your Institution's Accessibility Office:** For validation help
- **PDF Association:** For PDF/UA compliance questions
- **GitHub Issues:** For bugs in the stylesheet (if hosted there)

---

## Additional Resources

- **Full Guide:** `ACCESSIBILITY_GUIDE.md`
- **Quick Reference:** `QUICK_REFERENCE.md`
- **Template:** `lecture-notes-template.tex`
- **Stylesheet:** `lecture-notes-a11y.sty`

---

**Last Updated:** February 3, 2025

**Remember:** Perfect accessibility is a journey, not a destination. Test, iterate, and improve!