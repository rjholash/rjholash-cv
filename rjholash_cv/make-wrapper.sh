#!/bin/bash
# Hybrid Make wrapper that uses PowerShell for LaTeX compilation
# Usage: ./make-wrapper.sh [target]

TARGET=${1:-cv}
CV_DIR="/mnt/e/New-CV-Folder-LLM/rjholash_cv"

case "$TARGET" in
    cv|compile)
        echo "🔧 Compiling CV with XeLaTeX..."
        powershell.exe -Command "cd 'E:\New-CV-Folder-LLM\rjholash_cv'; xelatex -output-directory=compiled cv.tex"
        if [ $? -eq 0 ]; then
            echo "📚 Processing bibliography..."
            powershell.exe -Command "cd 'E:\New-CV-Folder-LLM\rjholash_cv'; biber compiled/cv"
            echo "🔧 Second XeLaTeX pass..."
            powershell.exe -Command "cd 'E:\New-CV-Folder-LLM\rjholash_cv'; xelatex -output-directory=compiled cv.tex"
            echo "🔧 Final XeLaTeX pass..."
            powershell.exe -Command "cd 'E:\New-CV-Folder-LLM\rjholash_cv'; xelatex -output-directory=compiled cv.tex"
            echo "✅ CV compilation completed!"
        fi
        ;;
    clean)
        echo "🧹 Cleaning auxiliary files..."
        rm -f "$CV_DIR/compiled"/*.aux "$CV_DIR/compiled"/*.bbl "$CV_DIR/compiled"/*.bcf \
              "$CV_DIR/compiled"/*.blg "$CV_DIR/compiled"/*.log "$CV_DIR/compiled"/*.out \
              "$CV_DIR/compiled"/*.run.xml "$CV_DIR/compiled"/*.synctex.gz
        echo "✅ Cleanup completed!"
        ;;
    view)
        $0 cv
        if [ -f "$CV_DIR/compiled/cv.pdf" ]; then
            echo "👁️ Opening PDF..."
            powershell.exe -Command "Start-Process 'E:\New-CV-Folder-LLM\rjholash_cv\compiled\cv.pdf'"
        fi
        ;;
    help|*)
        echo "📖 Hybrid Make Wrapper for CV Compilation"
        echo ""
        echo "Usage: $0 [target]"
        echo ""
        echo "Available targets:"
        echo "  cv      - Compile the CV (default)"
        echo "  clean   - Clean auxiliary files"
        echo "  view    - Compile and open PDF"
        echo "  help    - Show this help"
        ;;
esac