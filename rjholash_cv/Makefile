# Windows-Compatible Makefile for LaTeX CV compilation
# Compatible with Chocolatey Make on Windows
# Usage: make cv, make clean, make view, make help

# Variables
TEX_FILE = cv.tex
OUTPUT_DIR = compiled
PDF_FILE = $(OUTPUT_DIR)/cv.pdf

# Default target
.PHONY: all cv clean view help check-deps info quick distclean

all: cv

# Check for required dependencies (Windows compatible)
check-deps:
	@echo 🔍 Checking dependencies on Windows...
	@where xelatex >nul 2>&1 || (echo ❌ ERROR: xelatex not found. Please install LaTeX distribution. && exit 1)
	@where biber >nul 2>&1 || (echo ❌ ERROR: biber not found. Please install biber. && exit 1)
	@echo ✅ All dependencies found!

# Show system information (Windows compatible)
info:
	@echo 📊 System Information:
	@echo    OS: Windows
	@echo    LaTeX file: $(TEX_FILE)
	@echo    Output directory: $(OUTPUT_DIR)
	@echo    Final PDF: $(PDF_FILE)
	@echo    XeLaTeX: 
	@where xelatex 2>nul || echo Not found
	@echo    Biber: 
	@where biber 2>nul || echo Not found

# Create output directory (Windows compatible)
$(OUTPUT_DIR):
	@echo 📁 Creating output directory...
	@if not exist $(OUTPUT_DIR) mkdir $(OUTPUT_DIR)

# Compile CV (Windows compatible)
cv: check-deps $(OUTPUT_DIR)
	@echo 🔧 Compiling CV with XeLaTeX on Windows...
	@echo 📄 Processing: $(TEX_FILE)
	xelatex -output-directory=$(OUTPUT_DIR) $(TEX_FILE)
	@echo 📚 Processing bibliography with biber...
	biber $(OUTPUT_DIR)/cv
	@echo 🔧 Second XeLaTeX pass (resolving references)...
	xelatex -output-directory=$(OUTPUT_DIR) $(TEX_FILE)
	@echo 🔧 Final XeLaTeX pass (finalizing layout)...
	xelatex -output-directory=$(OUTPUT_DIR) $(TEX_FILE)
	@echo.
	@echo ✅ CV compilation completed successfully!
	@echo 📄 Output: $(PDF_FILE)
	@echo 💡 Use 'make view' to open the PDF

# Clean auxiliary files (Windows compatible)
clean:
	@echo 🧹 Cleaning auxiliary files on Windows...
	@if exist $(OUTPUT_DIR) del /Q $(OUTPUT_DIR)\*.aux $(OUTPUT_DIR)\*.bbl $(OUTPUT_DIR)\*.bcf $(OUTPUT_DIR)\*.blg $(OUTPUT_DIR)\*.log $(OUTPUT_DIR)\*.out $(OUTPUT_DIR)\*.run.xml $(OUTPUT_DIR)\*.synctex.gz 2>nul
	@echo ✅ Cleanup completed!

# View PDF (Windows compatible)
view: cv
	@echo 👁️ Opening PDF on Windows...
	@start $(PDF_FILE)

# Quick compile without dependency check (Windows compatible)
quick:
	@echo ⚡ Quick compilation (skipping dependency check)...
	@if not exist $(OUTPUT_DIR) mkdir $(OUTPUT_DIR)
	xelatex -output-directory=$(OUTPUT_DIR) $(TEX_FILE)
	biber $(OUTPUT_DIR)/cv
	xelatex -output-directory=$(OUTPUT_DIR) $(TEX_FILE)
	xelatex -output-directory=$(OUTPUT_DIR) $(TEX_FILE)
	@echo ✅ Quick compilation completed!

# Force clean (remove entire compiled directory)
distclean:
	@echo 🧹 Removing entire compiled directory...
	@if exist $(OUTPUT_DIR) rmdir /S /Q $(OUTPUT_DIR)
	@echo ✅ Complete cleanup finished!

# Help (Windows compatible)
help:
	@echo 📖 Windows-Compatible CV Compilation Makefile
	@echo.
	@echo Available targets:
	@echo   cv        - Compile the CV with full dependency check (default)
	@echo   quick     - Quick compilation (skip dependency check)
	@echo   clean     - Remove auxiliary files only
	@echo   distclean - Remove entire compiled directory
	@echo   view      - Compile and open PDF
	@echo   check-deps- Check for required dependencies
	@echo   info      - Show system information
	@echo   help      - Show this help
	@echo.
	@echo Examples:
	@echo   make           # Compile CV
	@echo   make view      # Compile and open PDF
	@echo   make clean     # Clean auxiliary files
	@echo.
	@echo Detected OS: Windows (Chocolatey Make)