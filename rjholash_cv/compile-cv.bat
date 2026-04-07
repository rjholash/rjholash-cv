@echo off
REM Compile LaTeX CV with output to compiled directory
REM Usage: compile-cv.bat

echo Compiling CV with XeLaTeX...
echo.

REM Create compiled directory if it doesn't exist
if not exist "compiled" mkdir compiled

REM Compile with output directory specified
xelatex -output-directory=compiled cv.tex
if %errorlevel% neq 0 (
    echo ERROR: First XeLaTeX compilation failed
    pause
    exit /b 1
)

echo Running biber for bibliography...
biber compiled/cv
if %errorlevel% neq 0 (
    echo ERROR: Biber failed
    pause
    exit /b 1
)

echo Second XeLaTeX pass...
xelatex -output-directory=compiled cv.tex
if %errorlevel% neq 0 (
    echo ERROR: Second XeLaTeX compilation failed
    pause
    exit /b 1
)

echo Final XeLaTeX pass...
xelatex -output-directory=compiled cv.tex
if %errorlevel% neq 0 (
    echo ERROR: Final XeLaTeX compilation failed
    pause
    exit /b 1
)

echo.
echo ✅ CV compilation completed successfully!
echo Output files are in the 'compiled' directory.
echo Main PDF: compiled\cv.pdf

REM Optional: Open the PDF
set /p OPEN="Open PDF? (y/n): "
if /i "%OPEN%"=="y" start compiled\cv.pdf

pause