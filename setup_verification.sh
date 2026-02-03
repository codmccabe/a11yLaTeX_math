#!/bin/bash

#==============================================================================
# setup-verification.sh
# 
# Verification script for Accessible Lecture Notes environment
# 
# This script checks that your system has all required components for
# creating accessible PDF lecture notes with PDF/UA-1 compliance.
#
# Usage:
#   chmod +x setup-verification.sh
#   ./setup-verification.sh
#
#==============================================================================

# Color codes for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Counters
PASSED=0
FAILED=0
WARNING=0

# Helper function for printing results
print_result() {
  local status=$1
  local message=$2
  
  if [ "$status" = "PASS" ]; then
    echo -e "${GREEN}✓ PASS${NC} - $message"
    ((PASSED++))
  elif [ "$status" = "FAIL" ]; then
    echo -e "${RED}✗ FAIL${NC} - $message"
    ((FAILED++))
  else
    echo -e "${YELLOW}⚠ WARN${NC} - $message"
    ((WARNING++))
  fi
}

print_header() {
  echo ""
  echo -e "${BLUE}========================================${NC}"
  echo -e "${BLUE}$1${NC}"
  echo -e "${BLUE}========================================${NC}"
}

# Main checks
print_header "ACCESSIBLE LECTURE NOTES SETUP VERIFICATION"

echo "This script verifies that your system is ready to create accessible"
echo "PDF lecture notes with PDF/UA-1 compliance."
echo ""

#==============================================================================
# 1. LaTeX Installation Check
#==============================================================================

print_header "1. LaTeX Installation"

# Check if tex is installed
if command -v tex &> /dev/null; then
  TEX_VERSION=$(tex --version | head -n1)
  print_result "PASS" "LaTeX is installed: $TEX_VERSION"
else
  print_result "FAIL" "LaTeX not found. Please install TeX Live."
fi

# Check TeX Live version
if command -v tlmgr &> /dev/null; then
  TEXLIVE_VERSION=$(tlmgr --version | grep "TeX Live" | head -n1)
  
  # Extract year from version
  YEAR=$(echo $TEXLIVE_VERSION | grep -oP '\d{4}' | head -1)
  
  if [ "$YEAR" -ge 2025 ]; then
    print_result "PASS" "TeX Live 2025+ detected: $TEXLIVE_VERSION"
  elif [ "$YEAR" -ge 2024 ]; then
    print_result "WARN" "TeX Live 2024 detected - 2025+ recommended: $TEXLIVE_VERSION"
  else
    print_result "FAIL" "TeX Live too old (detected: $YEAR). Need 2025+."
  fi
else
  print_result "FAIL" "tlmgr not found. TeX Live installation may be incomplete."
fi

#==============================================================================
# 2. Required Packages
#==============================================================================

print_header "2. Required Packages"

# Check for pdfmanagement-testphase
if kpsewhich pdfmanagement-testphase.sty &> /dev/null; then
  print_result "PASS" "pdfmanagement-testphase package found"
else
  print_result "FAIL" "pdfmanagement-testphase not found. Run: tlmgr install pdfmanagement-testphase"
fi

# Check for tagpdf
if kpsewhich tagpdf.sty &> /dev/null; then
  print_result "PASS" "tagpdf package found"
else
  print_result "WARN" "tagpdf not found (optional). Run: tlmgr install tagpdf"
fi

# Check for hyperref
if kpsewhich hyperref.sty &> /dev/null; then
  print_result "PASS" "hyperref package found"
else
  print_result "FAIL" "hyperref not found. This is essential."
fi

# Check for amsmath
if kpsewhich amsmath.sty &> /dev/null; then
  print_result "PASS" "amsmath package found"
else
  print_result "WARN" "amsmath not found (recommended for math content)"
fi

# Check for TikZ
if kpsewhich tikz.sty &> /dev/null; then
  print_result "PASS" "TikZ package found (optional)"
else
  print_result "WARN" "TikZ not found (optional - only needed for TikZ graphics)"
fi

#==============================================================================
# 3. Compiler Engines
#==============================================================================

print_header "3. Compiler Engines"

# Check pdflatex
if command -v pdflatex &> /dev/null; then
  PDFLATEX_VERSION=$(pdflatex --version | head -n1)
  print_result "PASS" "pdflatex available: $PDFLATEX_VERSION"
else
  print_result "FAIL" "pdflatex not found. Install TeX Live."
fi

# Check lualatex
if command -v lualatex &> /dev/null; then
  LUALATEX_VERSION=$(lualatex --version | head -n1)
  print_result "PASS" "lualatex available (optional)"
else
  print_result "WARN" "lualatex not found (optional - pdflatex is recommended)"
fi

#==============================================================================
# 4. Optional Graphics Tools
#==============================================================================

print_header "4. Optional Graphics Tools"

# Check Asymptote
if command -v asy &> /dev/null; then
  ASY_VERSION=$(asy --version 2>&1 | head -n1)
  print_result "PASS" "Asymptote available (optional)"
else
  print_result "WARN" "Asymptote not found (optional - only needed for Asymptote graphics)"
fi

#==============================================================================
# 5. File System Checks
#==============================================================================

print_header "5. File System Checks"

# Check if we can write to current directory
if [ -w "." ]; then
  print_result "PASS" "Current directory is writable"
else
  print_result "FAIL" "Current directory is not writable"
fi

# Check for existing project structure
if [ -f "lecture-notes-a11y.sty" ]; then
  print_result "PASS" "lecture-notes-a11y.sty found in current directory"
else
  print_result "WARN" "lecture-notes-a11y.sty not in current directory"
fi

#==============================================================================
# 6. Validation Tools (Optional)
#==============================================================================

print_header "6. Validation Tools (Optional)"

echo "The following tools are helpful for validating accessible PDFs:"
echo ""

# Check for ghostscript (useful for PDF manipulation)
if command -v gs &> /dev/null; then
  print_result "PASS" "Ghostscript available (optional, for PDF validation)"
else
  print_result "WARN" "Ghostscript not found (optional - helpful for PDF work)"
fi

echo ""
echo "Manual validation tools to download:"
echo "  • PAC (PDF Accessibility Checker): https://www.access-for-all.ch/en/"
echo "  • NVDA Screen Reader: https://www.nvaccess.org/"
echo "  • Adobe Acrobat Pro: https://www.adobe.com/products/acrobat/"
echo ""

#==============================================================================
# 7. Summary
#==============================================================================

print_header "VERIFICATION SUMMARY"

TOTAL=$((PASSED + FAILED + WARNING))

echo -e "Total checks: $TOTAL"
echo -e "${GREEN}Passed: $PASSED${NC}"
echo -e "${RED}Failed: $FAILED${NC}"
echo -e "${YELLOW}Warnings: $WARNING${NC}"
echo ""

if [ $FAILED -gt 0 ]; then
  echo -e "${RED}SETUP INCOMPLETE${NC}"
  echo ""
  echo "Required actions:"
  echo "  1. Run: tlmgr update --all"
  echo "  2. Install any missing packages shown above"
  echo "  3. Ensure TeX Live 2025+ is installed"
  echo ""
  exit 1
elif [ $WARNING -gt 0 ]; then
  echo -e "${YELLOW}SETUP OK WITH WARNINGS${NC}"
  echo ""
  echo "Your system is ready to create accessible lecture notes."
  echo "Optional: Install tools noted above for enhanced functionality."
  echo ""
  exit 0
else
  echo -e "${GREEN}SETUP COMPLETE!${NC}"
  echo ""
  echo "Your system is fully configured for creating accessible PDF lecture notes."
  echo ""
  echo "Next steps:"
  echo "  1. Read: QUICK_REFERENCE.md (5 minutes)"
  echo "  2. Compile: pdflatex lecture-notes-template.tex"
  echo "  3. Validate: Use PAC from https://www.access-for-all.ch/en/"
  echo "  4. Create: Start your first lecture notes document"
  echo ""
  exit 0
fi