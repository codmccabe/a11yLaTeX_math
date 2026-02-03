# Accessible Lecture Notes Stylesheet

A comprehensive, accessibility-first LaTeX stylesheet for creating PDF/UA-1 compliant lecture notes with support for TikZ and Asymptote graphics.

## 🎯 Goals & Features

- **PDF/UA-1 Compliant:** Meets ISO 14289-1:2014 universal accessibility standards
- **WCAG 2.1 Level AA:** High web content accessibility guidelines coverage
- **Screen Reader Ready:** Full semantic tagging for assistive technologies
- **Mathematics Support:** Proper equation environments with descriptions
- **Graphics Integration:** TikZ and Asymptote with comprehensive alt-text support
- **Color Accessible:** High contrast WCAG AA compliant color palette
- **Table-Friendly:** Accessible table structure and headers
- **Self-Documenting:** Includes guides, templates, and examples

## 📦 What's Included

### Core Files

1. **`lecture-notes-a11y.sty`** - Main stylesheet
   - Semantic document structure
   - Accessible color palette
   - Mathematical typesetting commands
   - Figure and table helpers
   - Theorem environments

2. **`lecture-notes-template.tex`** - Working example
   - Demonstrates all features
   - Best practices throughout
   - Ready to compile and validate
   - Includes sample content

### Documentation

3. **`ACCESSIBILITY_GUIDE.md`** - Comprehensive guide (10,000+ words)
   - Setup and installation
   - Best practices for each content type
   - Mathematical content accessibility
   - Figures, graphics, and tables
   - Document structure and semantics
   - Color and contrast requirements
   - Testing and validation procedures
   - Known limitations and workarounds

4. **`QUICK_REFERENCE.md`** - At-a-glance reference card
   - DO's and DON'Ts for each content type
   - Command quick reference
   - Common patterns and templates
   - Testing checklist

5. **`FAQ_TROUBLESHOOTING.md`** - Questions and solutions
   - Installation FAQs
   - Structure questions
   - Math and figure problems
   - Table accessibility
   - Testing and validation
   - Performance tuning
   - Common error messages

### Configuration

6. **`vscode-settings.json`** - VS Code configuration
   - Format settings for LaTeX
   - Tab and spacing configuration
   - Ready to integrate into your workspace

## 🚀 Quick Start

### 1. Installation

**Requires:** TeX Live 2025 or later (with all packages updated)

```bash
# Update TeX Live
tlmgr update --all

# Copy stylesheet to your project
cp lecture-notes-a11y.sty /path/to/your/project/
```

### 2. Create Your First Document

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

\title{My Lecture Notes}
\author{Your Name}

\begin{document}
\maketitle

\section{Introduction}
Your content here...

\end{document}
```

### 3. Compile

```bash
pdflatex lecture-notes.tex
```

### 4. Validate

Use **PAC** (free): https://www.access-for-all.ch/en/

## 📚 Documentation Structure

### For Quick Answers
→ Start with **`QUICK_REFERENCE.md`**
- DO's and DON'Ts
- Common patterns
- Command reference

### For Implementation Details
→ Use **`ACCESSIBILITY_GUIDE.md`**
- Full setup instructions
- Best practices for all content types
- Testing and validation procedures
- Detailed examples

### For Specific Problems
→ Check **`FAQ_TROUBLESHOOTING.md`**
- Installation issues
- Structure questions
- Compilation errors
- Validation problems

### For Working Examples
→ Study **`lecture-notes-template.tex`**
- Complete working document
- All features demonstrated
- Ready to compile and modify

## 🎨 Key Features Explained

### Semantic Structure
```latex
\section{Main Topic}           % Proper heading
\subsection{Subtopic}          % Nested structure
\begin{enumerate}              % Semantic lists
  \item First item
\end{enumerate}
```

### Mathematical Typesetting
```latex
\begin{equation}
  E = mc^2
  \label{eq:einstein}
\end{equation}

Use Equation~\eqref{eq:einstein} for reference.
```

### Accessible Figures
```latex
\begin{figure}[H]
  \centering
  \includegraphics[width=0.8\textwidth,
    alt={Clear description of what the image shows}]{image.pdf}
  \caption{Meaningful caption explaining the figure.}
  \label{fig:example}
\end{figure}
```

### Color with Semantic Meaning
```latex
\highlightimportant{This is important.}
% Combines color with text marker
```

### Accessible Tables
```latex
\begin{table}[H]
  \centering
  \caption{What this table shows}
  \begin{tabular}{ll}
    \toprule
    \textbf{Header 1} & \textbf{Header 2} \\
    \midrule
    Data 1 & Data 2 \\
    \bottomrule
  \end{tabular}
\end{table}
```

## 🔧 System Requirements

- **LaTeX:** TeX Live 2025 or later
- **Engine:** pdflatex or lualatex
- **Graphics:** TikZ (optional), Asymptote (optional)
- **Editor:** Any text editor (VS Code recommended)
- **Validation:** PAC or Adobe Acrobat (for testing)

## 📋 Accessibility Standards

This stylesheet targets:

| Standard | Target | Notes |
|----------|--------|-------|
| **PDF/UA-1** | ISO 14289-1:2014 | Universal PDF Accessibility |
| **WCAG 2.1** | Level AA | Web Content Accessibility Guidelines |
| **Section 508** | Federal Standard | U.S. accessibility requirements |
| **AODA** | Ontario Act | Canadian accessibility standards |

## 🧪 Testing Your PDFs

### Automated Tools

1. **PAC (PDF Accessibility Checker)** - Free
   - Download: https://www.access-for-all.ch/en/
   - Best for PDF/UA-1 validation

2. **Adobe Acrobat Pro** - Paid (~$182/year)
   - Full remediation and validation
   - Advanced testing features

### Manual Testing

1. **Screen Reader Testing** - NVDA (free)
   - https://www.nvaccess.org/
   - Verify reading order and alt-text

2. **Visual Review**
   - Print the PDF
   - Check hierarchy and clarity
   - Verify all links work

3. **Browser Testing**
   - Open in different PDF viewers
   - Check rendering and readability

## 💡 Best Practices Summary

### DO's ✅
- Use proper heading hierarchy (`\section`, `\subsection`)
- Provide alt-text for all figures
- Use equation environments for all math
- Create descriptive links
- Use semantic list environments
- Provide table captions and headers
- Validate with accessibility tools

### DON'Ts ❌
- Don't use styled text as headings (`{\large ...}`)
- Don't skip heading levels
- Don't rely on color alone for information
- Don't use `$$...$$` for math
- Don't create figures without captions
- Don't use manual indentation for lists
- Don't forget alt-text

## 🐛 Common Issues

### "Package pdfmanagement-testphase not found"
**Solution:** Update TeX Live: `tlmgr update --all`

### "Document is not tagged"
**Solution:** Verify pdfmanagement-testphase is loaded BEFORE `\documentclass`

### "Missing alt-text for images"
**Solution:** Add `alt={description}` to `\includegraphics` or use `\accessiblegraphic`

### "PDF is too large"
**Solution:** Enable compression in preamble:
```latex
\pdfcompresslevel=9
\pdfobjcompresslevel=3
```

See **`FAQ_TROUBLESHOOTING.md`** for comprehensive troubleshooting.

## 📖 Documentation Reference

### Quick Reference Card
**`QUICK_REFERENCE.md`** (2-3 pages)
- DO's and DON'Ts
- Command reference
- Common patterns
- Testing checklist

### Full Accessibility Guide  
**`ACCESSIBILITY_GUIDE.md`** (40+ pages)
- Complete setup instructions
- Mathematical content accessibility
- Figures and graphics with examples
- Table best practices
- Color and contrast guidelines
- Testing procedures
- Known limitations
- Troubleshooting

### FAQ & Troubleshooting
**`FAQ_TROUBLESHOOTING.md`** (30+ pages)
- Installation questions
- Structure and headings
- Mathematics accessibility
- Figures and graphics
- Tables and lists
- Colors and contrast
- Testing procedures
- Advanced topics
- Common errors and fixes

### Working Template
**`lecture-notes-template.tex`**
- Complete example document
- Demonstrates all features
- Ready to compile
- Contains sample content

## 🎓 Educational Use

This stylesheet is ideal for:
- University lecture notes
- Technical documentation
- Research papers
- Course materials
- Academic presentations
- Educational resources

All components are designed with accessibility for students with disabilities as a primary goal.

## 📝 File Inventory

```
lecture-notes-a11y/
├── README.md                    (This file)
├── lecture-notes-a11y.sty      (Main stylesheet)
├── lecture-notes-template.tex  (Working example)
├── ACCESSIBILITY_GUIDE.md      (Comprehensive guide)
├── QUICK_REFERENCE.md          (Quick reference card)
├── FAQ_TROUBLESHOOTING.md      (FAQ and troubleshooting)
└── vscode-settings.json        (VS Code configuration)
```

## 🔗 Resources

### Official Documentation
- [TeX Users Group - Accessibility](https://www.tug.org/twg/accessibility/)
- [Overleaf - Tagged PDF Guide](https://www.overleaf.com/learn/latex/An_introduction_to_tagged_PDF_files)
- [LaTeX Project - Tagging Project](https://latex3.github.io/tagging-project/)

### Standards
- [PDF/UA-1 (ISO 14289-1)](https://www.iso.org/standard/64599.html)
- [WCAG 2.1 Guidelines](https://www.w3.org/WAI/WCAG21/quickref/)
- [PDF Association](https://pdfa.org/)

### Tools
- [PAC Checker](https://www.access-for-all.ch/en/)
- [NVDA Screen Reader](https://www.nvaccess.org/)
- [Adobe Acrobat Pro](https://www.adobe.com/products/acrobat/pricing.html)

### Research
- [University of Kent - LaTeX Accessibility](https://research.kent.ac.uk/pqm/2025/10/20/latex-accessibility-updates/)
- [Michigan State University - LaTeX Accessibility Guide](https://libguides.lib.msu.edu/c.php?g=995742&p=8207771)
- [IEEE Vis - Making PDFs Accessible](https://ieeevis.org/year/2024/info/call-participation/make-pdf-accessible)

## 📋 Checklist for New Users

- [ ] TeX Live 2025+ installed with `tlmgr update --all`
- [ ] `lecture-notes-a11y.sty` copied to project directory
- [ ] Read Quick Reference (`QUICK_REFERENCE.md`) - 5 min
- [ ] Compile template document (`lecture-notes-template.tex`)
- [ ] Validate with PAC or Adobe Acrobat
- [ ] Read relevant sections of Accessibility Guide as needed
- [ ] Set up VS Code with `vscode-settings.json`
- [ ] Create your first lecture notes document

## 🤝 Contributing & Feedback

If you find issues or have suggestions:

1. **Test thoroughly** - Use PAC and screen readers
2. **Document the issue** - Provide specific examples
3. **Share feedback** - Help improve the stylesheet

## 📄 License

This stylesheet and documentation are provided for educational and institutional use. Modify freely for your needs.

## 🙏 Acknowledgments

Built on the excellent work of:
- **Ulrike Fischer** - tagpdf package
- **The LaTeX Project Team** - Tagging project
- **TeX Users Group** - Accessibility guidelines
- **University of Kent** - Practical accessibility research
- **Web Content Accessibility Guidelines (WCAG)** - Accessibility standards

## ⚠️ Important Notes

1. **No Solution is Perfect:** LaTeX was not designed for accessibility. This stylesheet provides the best current approach but manual validation is always required.

2. **Always Test:** Validate your PDFs with PAC and screen readers. Testing is non-negotiable.

3. **Stay Updated:** TeX Live updates frequently. Run `tlmgr update --all` regularly.

4. **Iterate:** Accessibility is a journey. Make improvements with each document.

5. **Help Others:** If you discover solutions to accessibility challenges, share them!

## 📞 Getting Help

### Quick Questions
→ Check **`QUICK_REFERENCE.md`**

### How-To Questions  
→ See **`ACCESSIBILITY_GUIDE.md`**

### Troubleshooting
→ Look in **`FAQ_TROUBLESHOOTING.md`**

### Still Stuck?
1. TeX Stack Exchange - For LaTeX questions
2. Your institution's accessibility office
3. PDF Association - For PDF/UA questions

---

## 🎉 Next Steps

1. **Start Here:** Read `QUICK_REFERENCE.md` (5 minutes)
2. **Try It:** Compile `lecture-notes-template.tex` 
3. **Validate:** Test with PAC (https://www.access-for-all.ch/)
4. **Learn:** Refer to `ACCESSIBILITY_GUIDE.md` as needed
5. **Create:** Start writing your accessible lecture notes!

---

**Version:** 1.1 (Bug fixes applied)  
**Last Updated:** February 3, 2025  
**Target Accessibility:** PDF/UA-1 + WCAG 2.1 Level AA  
**Engine:** pdflatex or lualatex with TeX Live 2025+  
**Status:** ✅ Production Ready - See BUG_FIX_v1.1.md for details

---

**Thank you for prioritizing accessibility in your educational materials!**

Accessible documents benefit not just students with disabilities, but all students:
- Better organization helps everyone understand
- Clear structure aids note-taking
- Alternative text aids learning different styles
- High contrast improves legibility
- Semantic structure enables reflow on different devices

Making your documents accessible makes them better for everyone. 🌟