# Academic CV - Robert John Holash PhD

This repository contains the LaTeX source code for Dr. Robert John Holash's academic curriculum vitae, specializing in muscle physiology and computational biology.

## Structure Overview

The CV is built using the **friggeri-cv** document class, providing a modern, professional academic layout with custom styling and sectioning.

### Document Components

#### Header Section
- **Name and Title**: Robert John Holash PhD
- **Specialization**: Muscle Physiology, Computational Biology
- **Professional Summary**: Brief overview of expertise and research focus
- **Contact Information**: Office location, ORCID, Google Scholar, ResearchGate, LinkedIn, Twitter profiles

#### Main Sections

1. **Education** (`\section{Education}`)
   - PhD in Muscle Physiology (2009-2017)
   - Master of Science in Exercise Physiology (1997-2000)
   - Bachelor's Degree in Physical Education (1990-1993)
   - Uses `entrylist` environment for consistent formatting

2. **Research and Professional Experience** (`\section{Research and Professional Experience}`)
   - Current: Professor (Teaching) - Exercise Physiology (2019-Current)
   - Previous positions in data science and systems analysis
   - Chronologically organized using `entrylist` environment

3. **Publications & Research** (`\section{Publications \& Research}`)
   - **Bibliography Integration**: Uses `biblatex` with external bibliography file
   - **Published Journal Articles**: Auto-generated from `bibliography.bib`
   - **Books/Book Chapters**: Separate bibliography section
   - **Conference Presentations**: Filtered by keyword "presentation"
   - **Theses**: Special bibliography section for dissertation work

4. **Research Supervision & Mentoring**
   - Current graduate students (committee member roles)
   - Graduated students (2021-2024)
   - Undergraduate research supervision (current and former)
   - Organized by supervisory role and time period

5. **Grants and Awards**
   - Major research grants (with monetary values)
   - Student training grants
   - Teaching and recognition awards
   - Research travel grants
   - Grant summary totals

6. **Teaching & Courses Taught**
   - Undergraduate courses with enrollment statistics
   - Graduate courses
   - Honours student supervision
   - Teaching portfolio summary

7. **Service and Professional Activities**
   - Research institute memberships
   - Faculty and university committee service
   - External academic service
   - Conference organization
   - Professional memberships
   - Volunteer and community service

8. **Media & Public Engagement**
   - Podcast appearances
   - News interviews and articles
   - Public education activities
   - Links to media content

9. **Training & Learning**
   - Professional development courses
   - Certification programs
   - Continuing education activities

10. **Certifications**
    - Professional certifications and licenses
    - Sport-specific qualifications
    - Technical certifications

## Technical Features

### Custom Styling
- **Color Scheme**: University of Calgary colors (UC_red: #d6001c, UC_gold: #ffcd00)
- **Icons**: FontAwesome5 integration for social media and academic profiles
- **Hyperlinks**: Blue colored links with custom formatting
- **Section Headers**: Gold-colored section headers with custom styling

### Bibliography Management
- **External Bibliography**: References stored in `bibliography.bib` file
- **Automatic Filtering**: Publications organized by type and keywords
- **Citation Formatting**: Academic citation style with proper formatting
- **Multiple Bibliography Sections**: Separate sections for different publication types

### Package Dependencies
Essential packages used:
- `friggeri-cv`: Main document class
- `fontawesome5`: Icons for social media profiles
- `biblatex`: Advanced bibliography management
- `hyperref`: Hyperlink support with custom colors
- `xcolor`: Color definitions and usage
- `smartdiagram`: Potential diagram support
- `tikz`: Graphics and diagram capabilities

## Compilation Instructions

### Required Files
1. `cv.tex` - Main LaTeX document
2. `bibliography.bib` - Bibliography database (not included in this repository)
3. `friggeri-cv.cls` - Document class file (not included)

### Compilation Process

#### Option 1: Cross-Platform Make (Recommended)
```bash
# Basic compilation (works on Windows, macOS, Linux)
make cv

# Compile and open PDF
make view

# Quick compilation (skips dependency check)
make quick

# Check system info and dependencies
make info
make check-deps

# Clean auxiliary files
make clean

# Complete cleanup (remove compiled directory)
make distclean

# Show all available options
make help
```

#### Option 2: Cross-Platform Shell Script
```bash
# On macOS/Linux (make executable first):
chmod +x compile-cv.sh
./compile-cv.sh

# On Windows (Git Bash/WSL):
bash compile-cv.sh

# Available options:
./compile-cv.sh --view    # Compile and open PDF
./compile-cv.sh --clean   # Clean auxiliary files
./compile-cv.sh --quick   # Skip dependency check
./compile-cv.sh --info    # Show system information
./compile-cv.sh --help    # Show help
```

#### Option 3: Platform-Specific Scripts
```bash
# Windows only
compile-cv.bat

# PowerShell (Windows)
.\compile-cv.ps1
```

#### Option 4: Manual Cross-Platform Compilation
```bash
# Create directory (cross-platform)
mkdir -p compiled

# Compile with output directory specified
xelatex -output-directory=compiled cv.tex
biber compiled/cv
xelatex -output-directory=compiled cv.tex
xelatex -output-directory=compiled cv.tex
```

## Compilation Commands Quick Reference

### Cross-Platform Make Commands (Recommended)
```bash
make cv        # Compile CV with dependency check
make view      # Compile and open PDF
make quick     # Fast compile (skip dependency check)
make clean     # Remove auxiliary files only
make distclean # Remove entire compiled directory
make info      # Show system and file information
make check-deps# Verify LaTeX dependencies
make help      # Show all available commands
```

### Cross-Platform Shell Script Commands  
```bash
./compile-cv.sh           # Basic compilation
./compile-cv.sh --view    # Compile and open PDF
./compile-cv.sh --clean   # Clean auxiliary files  
./compile-cv.sh --quick   # Skip dependency check
./compile-cv.sh --info    # Show system information
./compile-cv.sh --help    # Show help and options
```

### Platform-Specific Commands
```bash
# Windows Batch
compile-cv.bat

# Windows PowerShell  
.\compile-cv.ps1
```

**Note**: The document specifies `%!TEX TS-program = xelatex` indicating XeLaTeX is the preferred compiler.

### Font Requirements
The CV uses custom fonts managed by `fontspec` package. Ensure you have:
- System fonts available for XeLaTeX compilation
- FontAwesome fonts for icons

### Cross-Platform Setup

#### Prerequisites for All Platforms
- **LaTeX Distribution**: 
  - **Windows**: MiKTeX or TeX Live
  - **macOS**: MacTeX (TeX Live for Mac)
  - **Linux**: TeX Live (via package manager)
- **Biber**: Bibliography processor (usually included with LaTeX distributions)
- **Make** (optional but recommended): 
  - **Windows**: Available via Git for Windows, WSL, or Chocolatey
  - **macOS**: Install Xcode Command Line Tools (`xcode-select --install`)
  - **Linux**: Usually pre-installed (`sudo apt install make` if needed)

#### Platform-Specific Notes
- **Windows**: 
  - Git Bash provides Unix-like shell for running scripts
  - WSL (Windows Subsystem for Linux) offers full Linux compatibility
  - PowerShell and batch scripts provided for native Windows experience
- **macOS**: 
  - All Unix tools available natively
  - Homebrew can install additional tools if needed
- **Linux**: 
  - All tools typically available via package manager
  - Scripts work natively in any shell

## Quick Start Guide

### For Multi-Platform Users (Recommended)

If you work across Windows, macOS, and Linux computers:

1. **Navigate to your CV directory**:
   ```bash
   cd path/to/rjholash_cv
   ```

2. **Compile your CV** (choose one):
   ```bash
   # Option 1: Using Make (universal)
   make cv
   
   # Option 2: Using shell script
   ./compile-cv.sh
   ```

3. **View your PDF**:
   ```bash
   make view          # Compile and auto-open PDF
   # OR
   ./compile-cv.sh --view
   ```

### Platform-Specific Quick Start

**Windows users:**
```cmd
compile-cv.bat
# OR
.\compile-cv.ps1
```

**macOS/Linux users:**
```bash
make cv
# OR (make executable first)
chmod +x compile-cv.sh
./compile-cv.sh
```

### Available Compilation Files

All compilation scripts are located in the main CV directory:
- **`Makefile`** - Cross-platform make-based compilation (recommended)
- **`compile-cv.sh`** - Cross-platform bash/shell script
- **`compile-cv.bat`** - Windows batch file
- **`compile-cv.ps1`** - Windows PowerShell script

## Customization Guide
### Adding New Entries
- **Publications**: Add entries to `bibliography.bib` file with appropriate keywords
- **Courses**: Update teaching sections with new course information

### Modifying Colors
Update color definitions in the preamble:
```latex
\definecolor{UC_red}{HTML}{d6001c}
\definecolor{UC_gold}{HTML}{ffcd00}
```

### Section Management
- Add new sections using `\section{Section Name}`
- Use `entrylist` environment for consistent formatting
- Maintain chronological order (newest first)

## Maintenance Notes

### Regular Updates Required
- Bibliography entries for new publications
- Teaching assignments and student numbers
- Grant awards and funding amounts
- Service commitments and committee memberships
- Media appearances and public engagement

### Version Control Recommendations
- Tag major career milestones (promotions, tenure)
- Commit changes after significant updates
- Maintain separate branches for different application purposes

### File Organization
```
cv-repository/
├── cv.tex                 # Main CV document
├── bibliography.bib       # Publications database
├── friggeri-cv.cls       # Document class
├── README.md             # This file
│
├── Makefile              # Cross-platform make compilation
├── compile-cv.sh         # Cross-platform shell script  
├── compile-cv.bat        # Windows batch script
├── compile-cv.ps1        # PowerShell script
│
├── compiled/             # All compilation output
│   ├── cv.pdf           # Final PDF
│   └── [aux files]      # LaTeX auxiliary files
│
└── img/                  # Images, fonts, and assets
    ├── *.png            # Image files (UC logos, etc.)
    ├── *.ttf, *.otf     # Font files (Lato, TeX Gyre Heros)
    ├── *.sty            # Style files
    └── [other assets]   # Additional supporting files
```

## Academic Context

This CV reflects a career trajectory in:
- **Exercise and Muscle Physiology**: Research focus on skeletal muscle function
- **Computational Biology**: 3D stochastic modeling and data science applications
- **Academic Teaching**: Undergraduate and graduate instruction
- **Research Supervision**: Extensive mentoring of graduate and undergraduate researchers

The format is optimized for academic positions in kinesiology, exercise physiology, and related fields, emphasizing research productivity, teaching excellence, and service contributions.

## Support and Issues

For questions about the LaTeX compilation or document structure, consult:
- LaTeX documentation for `biblatex` and `fontspec` packages
- Friggeri CV class documentation
- XeLaTeX compilation guides

## Troubleshooting

### Common Issues

#### LaTeX Dependencies Missing
If you get "command not found" errors:
- **Windows**: Install MiKTeX or TeX Live
- **macOS**: Install MacTeX from https://tug.org/mactex/
- **Linux**: `sudo apt install texlive-full biber` (Ubuntu/Debian)

#### Make Command Not Found
- **Windows**: Install Git for Windows (includes Git Bash) or use WSL
- **macOS**: Install Xcode Command Line Tools: `xcode-select --install`
- **Linux**: Install make: `sudo apt install make`

#### Permission Denied (Shell Script)
On macOS/Linux, make the script executable:
```bash
chmod +x compile-cv.sh
```

#### Bibliography Issues
If citations don't appear:
1. Ensure `bibliography.bib` exists and contains your publications
2. Run the full compilation sequence (XeLaTeX → Biber → XeLaTeX → XeLaTeX)
3. Check that bibliography entries have the correct keywords for filtering

#### Font Issues
If fonts are missing:
- Ensure FontAwesome fonts are installed on your system
- Check that the included font files (Lato, TeX Gyre Heros) are accessible
- Try compiling with different LaTeX engines if XeLaTeX fails

### Getting Help
- Check the LaTeX log files in the `compiled/` directory for detailed error messages
- Use `make info` or `./compile-cv.sh --info` to verify system setup
- Consult LaTeX documentation for package-specific issues

The document structure follows standard academic CV conventions while incorporating modern design elements appropriate for contemporary academic applications.