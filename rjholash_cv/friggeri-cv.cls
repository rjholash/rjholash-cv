%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% 
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\ProvidesClass{friggeri-cv}[2012/04/30 CV class]
\NeedsTeXFormat{LaTeX2e}

\DeclareOption{print}{\def\@cv@print{}}
\DeclareOption*{%
  \PassOptionsToClass{\CurrentOption}{article}%
}
\ProcessOptions\relax
\LoadClass{article}


%%%%%%%%%%
% Colors %
%%%%%%%%%%

\RequirePackage{xcolor}

\definecolor{white}{RGB}{255,255,255}

\definecolor{darkgray}{HTML}{333333}
\definecolor{gray}{HTML}{4D4D4D}
\definecolor{lightgray}{HTML}{999999}
\definecolor{green}{HTML}{C2E15F}
\definecolor{orange}{HTML}{FDA333}
\definecolor{purple}{HTML}{D3A4F9}
\definecolor{UC_red}{HTML}{d6001c}
\definecolor{UC_gold}{HTML}{ffcd00}
\definecolor{red}{HTML}{FB4485}
\definecolor{blue}{HTML}{6CE0F1}
\definecolor{pblue}{HTML}{0395DE}
\definecolor{materialpurple}{HTML}{9C27B0}
\definecolor{materialindigo}{HTML}{3F51B5}
\definecolor{materialblue}{HTML}{2196F3}
\definecolor{materialcyan}{HTML}{00BCD4}
\definecolor{materialteal}{HTML}{009688}
\definecolor{materialgreen}{HTML}{4CAF50}
\definecolor{materiallime}{HTML}{CDDC39}
\definecolor{materialamber}{HTML}{FFC107}
\definecolor{materialbrown}{HTML}{795548}
\definecolor{materialred}{HTML}{FF4436}
\definecolor{materialorange}{HTML}{FF5722}
\ifdefined\@cv@print
  \colorlet{green}{gray}
  \colorlet{orange}{gray}
  \colorlet{purple}{gray}
  \colorlet{red}{gray}
  \colorlet{blue}{gray}
  \colorlet{fillheader}{white}
  \colorlet{header}{gray}
\else
  \colorlet{fillheader}{white}
  \colorlet{header}{gray}
\fi
\colorlet{textcolor}{gray}
\colorlet{headercolor}{gray}

%%%%%%%%%
% Fonts %
%%%%%%%%%

% \RequirePackage[quiet]{fontspec}
% \RequirePackage[math-style=TeX,vargreek-shape=unicode]{unicode-math}
% 
% \newfontfamily\bodyfont[]{Helvetica Neue}
% \newfontfamily\thinfont[]{Helvetica Neue UltraLight}
% \newfontfamily\headingfont[]{Helvetica Neue Condensed Bold}
% 
% \defaultfontfeatures{Mapping=tex-text}
% \setmainfont[Mapping=tex-text, Color=textcolor]{Helvetica Neue Light}
% 
% \setmathfont{XITS Math}

%%% modified by Karol Kozioł for ShareLaTex use
\RequirePackage[quiet]{fontspec}
\RequirePackage[math-style=TeX]{unicode-math}
\RequirePackage{graphicx}

\newfontfamily\bodyfont
[BoldFont=texgyreheros-bold.otf,
ItalicFont=texgyreheros-italic.otf,
BoldItalicFont=texgyreheros-bolditalic.otf,
Path=./img/]
{texgyreheros-regular.otf}
\newfontfamily\thinfont[Path=./img/]{Lato-Light.ttf}
% or for thiner version
%\newfontfamily\thinfont[Path=./img/]{Lato-Hairline.ttf}
\newfontfamily\headingfont[Path=./img/]{texgyreheros-bold.otf}

\defaultfontfeatures{Mapping=tex-text}
\setmainfont
[Mapping=tex-text, Color=textcolor,
BoldFont=texgyreheros-bold.otf,
ItalicFont=texgyreheros-italic.otf,
BoldItalicFont=texgyreheros-bolditalic.otf,
Path=./img/]
{texgyreheros-regular.otf}

\setmathfont{latinmodern-math.otf}
%%%

%%%%%%%%%%
% Header %
%%%%%%%%%%

\RequirePackage{tikz}

\newcommand{\rolefont}{%
  \fontsize{14pt}{24pt}\selectfont%
  \thinfont%
  \color{white}%
}
\newcommand{\header}[3]{%
  \begin{tikzpicture}[remember picture,overlay]
    \node [rectangle, fill=fillheader, anchor=north, minimum width=\paperwidth, minimum height=3cm] (box) at (current page.north){};
    \node [anchor=center] (name) at (box) {%
      \fontsize{26pt}{56pt}\color{header}%
      {\thinfont #1}{\bodyfont  #2}
    };
    \node [anchor=north] at (name.south) {%
      \fontsize{14pt}{24pt}\color{UC_gold}%
      \headingfont #3%
    };
    \node [anchor=west, xshift=16.8cm, yshift= -1.3cm] at (current page.north west) {\includegraphics[width=3cm,height=2.5cm]{img/UC-vert-rgb.png}}; % Add the image file path here
  \end{tikzpicture}
  \vspace{0.5cm}
  \vspace{-2\parskip}
}


% \newcommand{\header}[3]{%
%   \begin{tikzpicture}[remember picture,overlay]
%     \node [rectangle, fill=fillheader, anchor=north, minimum width=\paperwidth, minimum height=3cm] (box) at (current page.north){};
%     \node [anchor=center] (name) at (box) {%
%       \fontsize{26pt}{56pt}\color{header}%
%       {\thinfont #1}{\bodyfont  #2}
%     };
%     \node [anchor=north] at (name.south) {%
%       \fontsize{14pt}{24pt}\color{UC_gold}%
%       \bodyfont #3%
%     };
%     \node [anchor=west, xshift=15.8cm, yshift=-0.3cm] at (current page.north west) {\includegraphics[width=3cm,height=1.5cm]{img/UC-vert-black.png}}; % Add the image file path here
%   \end{tikzpicture}
%   \vspace{0.5cm}
%   \vspace{-2\parskip}
% }

%\newcommand{\header}[3]{%
%  \begin{tikzpicture}[remember picture,overlay]
%    \node [rectangle, fill=fillheader, anchor=north, minimum width=\paperwidth, minimum height=3cm] (box) at (current page.north){};
%    \node [anchor=center] (name) at (box) {%
%      \fontsize{26pt}{56pt}\color{header}%
%      {\thinfont #1}{\bodyfont  #2}
%    };
%    \node [anchor=north] at (name.south) {%
%      \fontsize{14pt}{24pt}\color{pblue}%
%      \bodyfont #3%
%    };
%  \end{tikzpicture}
%  \vspace{0.5cm}
%  \vspace{-2\parskip}
%}


%%%%%%%%%%%%%
% Structure %
%%%%%%%%%%%%%
\RequirePackage{parskip}

%\newcounter{colorCounter}
%\def\@sectioncolor#1#2#3{%
%  {%
%    \color{%
%      \ifcase\value{colorCounter}%
%        blue\or%
%        red\or%
%        orange\or%
%        green\or%
%        purple\else%
%        headercolor\fi%
%    } #1#2#3%
%  }%
%  \stepcounter{colorCounter}%
%}

\newcounter{colorCounter}
\def\@sectioncolor#1#2#3{%
  {%
    \color{%
      \ifcase\value{colorCounter}%
        UC_red\or%
        UC_red\or%
        UC_red\or%
        UC_red\or%
        UC_red\else%
        UC_red\fi%
    } #1#2#3%
  }%
  \stepcounter{colorCounter}%
}

\renewcommand{\section}[1]{
  \par\vspace{\parskip}
  {%
    \LARGE\headingfont\color{headercolor}%
    \@sectioncolor #1%
  }
  \par\vspace{\parskip}
}

\renewcommand{\subsection}[2]{
  \par\vspace{.5\parskip}%
  \Large\headingfont\color{headercolor} #2%
  \par\vspace{.25\parskip}%
}

\pagestyle{empty}


%%%%%%%%%%%%%%%%%%%%
% List environment %
%%%%%%%%%%%%%%%%%%%%

\setlength{\tabcolsep}{0pt}
% \newenvironment{entrylist}{%
%   \begin{tabular*}{\textwidth}{@{\extracolsep{\fill}}ll}
% }{%
%   \end{tabular*}
%}

\newenvironment{entrylist}{%
}{%
}
\renewcommand{\bfseries}{\headingfont\color{headercolor}}
\newcommand{\entry}[4]{%
\par
  \noindent\parbox[t]{%
    \dimexpr\textwidth-14.8cm\relax}{\raggedright #1}\parbox[t]{14.8cm}{%
    \textbf{#2}%
    \hfill%
    {\footnotesize\addfontfeature{Color=lightgray} #3}\par
    #4\vspace{\parsep}%
    
  }\par}



%\renewcommand{\bfseries}{\headingfont\color{headercolor}}
%\newcommand{\entry}[4]{%
%  #1&\parbox[t]{11.8cm}{%
%    \textbf{#2}%
%    \hfill%
%    {\footnotesize\addfontfeature{Color=pblue} #3}\\%
%   #4\vspace{\parsep}%
%  }\\}


%%%%%%%%%%%%%%
% Side block %
%%%%%%%%%%%%%%

\RequirePackage[absolute,overlay]{textpos}
\setlength{\TPHorizModule}{1cm}
\setlength{\TPVertModule}{1cm}
\newenvironment{aside}{%
  \let\oldsection\section
  \renewcommand{\section}[1]{
    \par\vspace{\baselineskip}{\large\headingfont\color{UC_gold} ##1}
  }
  \begin{textblock}{3.0}(1.8, 0.55)
  \begin{flushright}
  \obeycr
}{%
  \restorecr
  \end{flushright}
  \end{textblock}
  \let\section\oldsection
}

%%%%%%%%%%%%%%%%
% Bibliography %
%%%%%%%%%%%%%%%%

\RequirePackage[style=verbose, maxnames=99, sorting=ydnt]{biblatex}

\DeclareFieldFormat[article]{title}{#1\par}
\DeclareFieldFormat[inproceedings]{title}{#1\par}
\DeclareFieldFormat[book]{title}{#1\par}
\DeclareFieldFormat[thesis]{title}{#1\par}
\DeclareFieldFormat[report]{title}{#1\par}


\DeclareBibliographyDriver{article}{%
  \printfield{title}%
  \newblock%
  \printnames{author}%
  \par%
  \newblock%
  {%
    \footnotesize\addfontfeature{Color=lightgray}\itshape%
    \usebibmacro{journal+issuetitle}%
    \setunit{\space}%
    \vspace{0.2\baselineskip} % Adjust the spacing here
    \printfield{pages}%
    \newunit%
    \printlist{publisher}%
    \setunit*{\addcomma\space}%
    \printfield{doi}%
    \vspace{0.2\baselineskip} % Adjust the spacing here
    \newunit%
  }
  \par\vspace{0.3\baselineskip}
}

%\DeclareBibliographyDriver{article}{%
% \printfield{title}%
%  \newblock%
%  \printnames{author}%
%  \par%
%  \newblock%
%  {%
%    \footnotesize\addfontfeature{Color=lightgray}\itshape%
%    \usebibmacro{journal+issuetitle}%
%    \setunit{\space}%
%    \printfield{pages}%
%    \newunit%
%    \printlist{publisher}%
%    \setunit*{\addcomma\space}%
   % commented out to prevent double date 
%   \printfield{doi}%
%    \newunit%
%  }
%  \par\vspace{0.3\baselineskip}
%}

\DeclareBibliographyDriver{inproceedings}{%
  \printfield{title}%
  \newblock%
  \printnames{author}%
  \newblock%
  \par%
  \newblock%
  {%
    \footnotesize\addfontfeature{Color=lightgray}%
    \usebibmacro{journal+issuetitle}%\
    \printfield{booktitle}%
    \setunit{\addcomma\space}%
    %\printfield{year}%
    \setunit{\addcomma\space}%
    \printlist{location}%
    \newunit%
  }
  \par\vspace{0.3\baselineskip}
}

\DeclareBibliographyDriver{book}{%
  \printfield{title}%
  \newblock%
  \printnames{author}%
  \par%
  \newblock%
  {%
   % \footnotesize\addfontfeature{Color=darkgray}\itshape%
    \footnotesize\addfontfeature{Color=lightgray}\itshape%
    \iffieldundef{chapter}{}{\printtext{Chapter }\printfield{chapter}\addcolon\space}%
    \printfield{booktitle}%
    \setunit*{\addcomma\space}%
    \printfield{year}%
    \setunit{\space}%
    \iffieldundef{pages}{}{\addcomma\space pp. \printfield{pages}}%
    \newunit%
    \printlist{publisher}%
    \setunit*{\addcomma\space}%
  }
   \printlist{note}%
    \setunit*{\addcomma\space}%
    \newunit%
  \par\vspace{0.3\baselineskip}
}

\DeclareBibliographyDriver{thesis}{%
  \printfield{title}%
  \newblock%
  \printnames{author}%
  \par%
  \newblock%
  {%
    \footnotesize\addfontfeature{Color=darkgray}\itshape%
    \printfield{note}%
    \setunit*{\addcomma\space}%
   % \newunit%
    \setunit{\addcomma\space}%
  %  \printfield{year}%
    \setunit{\addcomma\space}%
    \newunit%
  }
  \par\vspace{0.3\baselineskip}
}

\DeclareBibliographyDriver{report}{%
  \printfield{title}%
  \newblock%
  \printnames{author}%
  \par%
  \newblock%
  {%
    \footnotesize\addfontfeature{Color=lightgray}\itshape%
    \printfield{type}%
    \setunit{\space}%
    \printfield{number}%
    \setunit{\addcomma\space}%
    \printfield{year}%
    \newunit%
  }
  \par\vspace{0.3\baselineskip}
}

\DeclareNameFormat{author}{%
  \small\addfontfeature{Color=lightgray}%
  \ifgiveninits
    {\usebibmacro{name:given-family}
      {\namepartfamily}
      {\namepartgiveni}
      {\namepartprefix}
      {\namepartsuffix}}
    {\usebibmacro{name:given-family}
      {\namepartfamily}
      {\namepartgiven}
      {\namepartprefix}
      {\namepartsuffix}}%
  \usebibmacro{name:andothers}
}

\newcommand{\printbibsection}[2]{%
  \begin{refsection}%
    \newrefcontext[sorting=chronological]%
    \nocite{*}%
    \printbibliography[type={#1}, title={#2}, heading=subbibliography]%
  \end{refsection}
}

\DeclareSortingTemplate{chronological}{
  \sort[direction=descending]{\field{year}}
  \sort[direction=descending]{\field{month}}
}



%%%%%%%%%%%%%%%%
% Other tweaks %
%%%%%%%%%%%%%%%%
%changed from left=6.0 in orignial
\RequirePackage[left=3.0cm,top=2cm,right=2cm,bottom=2.5cm,nohead,nofoot]{geometry}
\RequirePackage{hyperref}