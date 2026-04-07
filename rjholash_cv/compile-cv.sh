#!/bin/bash
# Cross-platform shell script for CV compilation
# Compatible with Windows (Git Bash/WSL), macOS, and Linux
# Usage: ./compile-cv.sh [options]

set -e  # Exit on error

# Configuration
TEX_FILE="cv.tex"
OUTPUT_DIR="compiled"
PDF_FILE="$OUTPUT_DIR/cv.pdf"

# Colors for output (if terminal supports them)
if [ -t 1 ]; then
    RED='\033[0;31m'
    GREEN='\033[0;32m'
    YELLOW='\033[1;33m'
    BLUE='\033[0;34m'
    CYAN='\033[0;36m'
    NC='\033[0m' # No Color
else
    RED=''
    GREEN=''
    YELLOW=''
    BLUE=''
    CYAN=''
    NC=''
fi

# Function to print colored output
print_status() {
    echo -e "${BLUE}🔧${NC} $1"
}

print_success() {
    echo -e "${GREEN}✅${NC} $1"
}

print_error() {
    echo -e "${RED}❌${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}⚠️${NC} $1"
}

print_info() {
    echo -e "${CYAN}ℹ️${NC} $1"
}

# Detect operating system
detect_os() {
    if [[ "$OSTYPE" == "msys" ]] || [[ "$OSTYPE" == "cygwin" ]] || [[ "$OSTYPE" == "win32" ]]; then
        OS="Windows"
        OPEN_CMD="start"
    elif [[ "$OSTYPE" == "darwin"* ]]; then
        OS="macOS"
        OPEN_CMD="open"
    elif [[ "$OSTYPE" == "linux-gnu"* ]]; then
        OS="Linux"
        OPEN_CMD="xdg-open"
    else
        OS="Unknown"
        OPEN_CMD="echo 'Cannot auto-open PDF on unknown OS:'"
    fi
}

# Check dependencies
check_dependencies() {
    print_status "Checking dependencies on $OS..."
    
    if ! command -v xelatex &> /dev/null; then
        print_error "xelatex not found. Please install a LaTeX distribution (TeX Live, MiKTeX, or MacTeX)."
        exit 1
    fi
    
    if ! command -v biber &> /dev/null; then
        print_error "biber not found. Please install biber for bibliography processing."
        exit 1
    fi
    
    print_success "All dependencies found!"
}

# Create output directory
create_output_dir() {
    if [ ! -d "$OUTPUT_DIR" ]; then
        print_status "Creating output directory: $OUTPUT_DIR"
        mkdir -p "$OUTPUT_DIR"
        print_success "Output directory created"
    fi
}

# Compile CV
compile_cv() {
    print_status "Compiling CV with XeLaTeX on $OS..."
    print_info "Processing: $TEX_FILE"
    
    # First pass
    print_status "First XeLaTeX pass..."
    xelatex -output-directory="$OUTPUT_DIR" "$TEX_FILE" || {
        print_error "First XeLaTeX pass failed"
        exit 1
    }
    
    # Bibliography
    print_status "Processing bibliography with biber..."
    biber "$OUTPUT_DIR/cv" || {
        print_error "Biber failed"
        exit 1
    }
    
    # Second pass
    print_status "Second XeLaTeX pass (resolving references)..."
    xelatex -output-directory="$OUTPUT_DIR" "$TEX_FILE" || {
        print_error "Second XeLaTeX pass failed"
        exit 1
    }
    
    # Final pass
    print_status "Final XeLaTeX pass (finalizing layout)..."
    xelatex -output-directory="$OUTPUT_DIR" "$TEX_FILE" || {
        print_error "Final XeLaTeX pass failed"
        exit 1
    }
    
    echo ""
    print_success "CV compilation completed successfully!"
    print_info "Output: $PDF_FILE"
}

# Open PDF
open_pdf() {
    if [ -f "$PDF_FILE" ]; then
        print_status "Opening PDF on $OS..."
        $OPEN_CMD "$PDF_FILE" &
        print_success "PDF opened"
    else
        print_error "PDF file not found: $PDF_FILE"
        exit 1
    fi
}

# Clean auxiliary files
clean_files() {
    print_status "Cleaning auxiliary files..."
    if [ -d "$OUTPUT_DIR" ]; then
        rm -f "$OUTPUT_DIR"/*.aux "$OUTPUT_DIR"/*.bbl "$OUTPUT_DIR"/*.bcf \
              "$OUTPUT_DIR"/*.blg "$OUTPUT_DIR"/*.log "$OUTPUT_DIR"/*.out \
              "$OUTPUT_DIR"/*.run.xml "$OUTPUT_DIR"/*.synctex.gz
        print_success "Cleanup completed!"
    else
        print_warning "No compiled directory found"
    fi
}

# Show help
show_help() {
    echo "Cross-Platform CV Compilation Script"
    echo ""
    echo "Usage: $0 [OPTIONS]"
    echo ""
    echo "Options:"
    echo "  -h, --help     Show this help message"
    echo "  -c, --clean    Clean auxiliary files"
    echo "  -v, --view     Compile and open PDF"
    echo "  -q, --quick    Quick compile (skip dependency check)"
    echo "  --info         Show system information"
    echo ""
    echo "Examples:"
    echo "  $0             # Compile CV"
    echo "  $0 --view      # Compile and open PDF"
    echo "  $0 --clean     # Clean auxiliary files"
    echo ""
    echo "Detected OS: $OS"
}

# Show system info
show_info() {
    echo "📊 System Information:"
    echo "   OS: $OS"
    echo "   Shell: $SHELL"
    echo "   LaTeX file: $TEX_FILE"
    echo "   Output directory: $OUTPUT_DIR"
    echo "   Final PDF: $PDF_FILE"
    echo "   XeLaTeX: $(which xelatex 2>/dev/null || echo 'Not found')"
    echo "   Biber: $(which biber 2>/dev/null || echo 'Not found')"
}

# Main execution
main() {
    detect_os
    
    case "${1:-}" in
        -h|--help)
            show_help
            exit 0
            ;;
        -c|--clean)
            clean_files
            exit 0
            ;;
        --info)
            show_info
            exit 0
            ;;
        -q|--quick)
            print_info "Quick compilation (skipping dependency check)"
            create_output_dir
            compile_cv
            ;;
        -v|--view)
            check_dependencies
            create_output_dir
            compile_cv
            open_pdf
            ;;
        "")
            # Default: compile CV
            check_dependencies
            create_output_dir
            compile_cv
            ;;
        *)
            print_error "Unknown option: $1"
            show_help
            exit 1
            ;;
    esac
}

# Run main function with all arguments
main "$@"