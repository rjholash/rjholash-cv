# PowerShell script to compile LaTeX CV
# Usage: .\compile-cv.ps1

Write-Host "🔧 Compiling CV with XeLaTeX..." -ForegroundColor Cyan
Write-Host ""

# Create compiled directory if it doesn't exist
if (-not (Test-Path "compiled")) {
    New-Item -ItemType Directory -Name "compiled"
    Write-Host "📁 Created 'compiled' directory" -ForegroundColor Green
}

# Function to run command and check exit code
function Invoke-LaTeXCommand {
    param($Command, $Description)
    
    Write-Host "▶️ $Description" -ForegroundColor Yellow
    
    try {
        Invoke-Expression $Command
        if ($LASTEXITCODE -ne 0) {
            throw "Command failed with exit code $LASTEXITCODE"
        }
        Write-Host "✅ $Description completed" -ForegroundColor Green
    }
    catch {
        Write-Host "❌ ERROR: $Description failed" -ForegroundColor Red
        Write-Host $_.Exception.Message -ForegroundColor Red
        exit 1
    }
}

# Compilation sequence
Invoke-LaTeXCommand "xelatex -output-directory=compiled cv.tex" "First XeLaTeX pass"
Invoke-LaTeXCommand "biber compiled/cv" "Bibliography processing"
Invoke-LaTeXCommand "xelatex -output-directory=compiled cv.tex" "Second XeLaTeX pass"
Invoke-LaTeXCommand "xelatex -output-directory=compiled cv.tex" "Final XeLaTeX pass"

Write-Host ""
Write-Host "🎉 CV compilation completed successfully!" -ForegroundColor Green
Write-Host "📄 Main PDF: compiled\cv.pdf" -ForegroundColor Cyan

# Optional: Open PDF
$open = Read-Host "Open PDF? (y/n)"
if ($open -eq "y" -or $open -eq "Y") {
    Start-Process "compiled\cv.pdf"
}