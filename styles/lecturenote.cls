%% lecturenote.cls
%% A clean, book-like class for collaborative lecture notes.
%% Requires a current TeX Live (2023 or later) with libertinus, tcolorbox,
%% titlesec, tocloft, cleveref and microtype.
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{lecturenote}[2026/12/03 v1.0 Elegant lecture-note class]

% ---------------------------------------------------------------------------
% 1. Options
% ---------------------------------------------------------------------------
\newif\ifln@twoside
\newif\ifln@draft
\newif\ifln@mono

\PassOptionsToClass{11pt,a4paper,oneside,openany}{book}

\DeclareOption{twoside}{\ln@twosidetrue\PassOptionsToClass{twoside}{book}}
\DeclareOption{oneside}{\ln@twosidefalse\PassOptionsToClass{oneside}{book}}
\DeclareOption{openright}{\PassOptionsToClass{openright}{book}}
\DeclareOption{openany}{\PassOptionsToClass{openany}{book}}
\DeclareOption{draft}{\ln@drafttrue}
\DeclareOption{mono}{\ln@monotrue}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{book}}
\ProcessOptions*\relax
\LoadClass{book}

% ---------------------------------------------------------------------------
% 2. Fonts and colours
% ---------------------------------------------------------------------------
\RequirePackage{iftex}
\ifPDFTeX
  \RequirePackage[T1]{fontenc}
  \RequirePackage[lining,proportional]{libertinus}
  % Mathematics uses the default Computer Modern fonts (simple and familiar).
\else
  % nomath: keep the default Computer Modern math fonts under XeLaTeX/LuaLaTeX
  \RequirePackage[nomath,lining,proportional]{libertinus}
\fi

\RequirePackage{xcolor}
\definecolor{lnink}{HTML}{1E232B}     % body text
\definecolor{lnblue}{HTML}{22496F}    % structural accent
\definecolor{lnteal}{HTML}{2E6E67}    % definitions
\definecolor{lncopper}{HTML}{9A5F33}  % examples / caution
\definecolor{lnmuted}{HTML}{6C7580}   % secondary text
\definecolor{lnsoft}{HTML}{D8E0E8}    % rules
\definecolor{lnpaper}{HTML}{F7F8FA}   % panels
\ifln@mono
  \colorlet{lnblue}{lnink}
  \colorlet{lnteal}{lnink}
  \colorlet{lncopper}{lnink}
  \colorlet{lnmuted}{black!58}
  \colorlet{lnsoft}{black!18}
  \colorlet{lnpaper}{black!4}
\fi

% ---------------------------------------------------------------------------
% 3. Page geometry and global typography
% ---------------------------------------------------------------------------
\RequirePackage{geometry}
\geometry{
  a4paper,
  inner=30mm, outer=54mm,
  top=28mm, bottom=30mm,
  headheight=24pt, headsep=7mm, footskip=14mm,
  marginparwidth=28mm, marginparsep=5mm
}

\RequirePackage{microtype}
\RequirePackage{etoolbox}
\RequirePackage[english]{babel}
\RequirePackage{csquotes}

\linespread{1.06}
\setlength{\parindent}{1.4em}
\setlength{\parskip}{0.22em plus 0.06em}
\setlength{\marginparpush}{8pt}
\raggedbottom

% ---------------------------------------------------------------------------
% 4. Mathematics and lists (other common packages live in config/packages.tex)
% ---------------------------------------------------------------------------
\RequirePackage{amsmath,amssymb,amsthm,mathtools}
\RequirePackage{enumitem}

\setlist{itemsep=0.22em, topsep=0.45em, parsep=0.16em, leftmargin=1.5em}
\setlist[itemize]{label=\textcolor{lnblue}{\textbullet}}
\setlist[enumerate]{label=\textcolor{lnblue}{\arabic*.}}

% ---------------------------------------------------------------------------
% 5. Captions
% ---------------------------------------------------------------------------
\RequirePackage{caption}
\captionsetup{
  font=small, labelfont={sf,bf,color=lnblue}, labelsep=period,
  justification=raggedright, singlelinecheck=false, skip=0.5em
}

% ---------------------------------------------------------------------------
% 6. Chapter and section design
% ---------------------------------------------------------------------------
\RequirePackage{titlesec}

\titleformat{\chapter}[display]
  {\normalfont\raggedright\thispagestyle{plain}}
  {\sffamily\bfseries\small\color{lnblue}%
   \MakeUppercase{\chaptertitlename}\enspace\thechapter}
  {0.7ex}
  {\sffamily\Huge\bfseries\color{lnink}}
  [\vspace{0.8ex}{\color{lnblue}\rule{\linewidth}{1pt}}\vspace{1.2ex}]
\titlespacing*{\chapter}{0pt}{0pt}{22pt}

\titleformat{\section}[hang]
  {\normalfont\sffamily\Large\bfseries\color{lnink}}
  {\color{lnblue}\thesection}{0.6em}{}
  [\vspace{0.3ex}{\color{lnsoft}\rule{\linewidth}{0.6pt}}]
\titlespacing*{\section}{0pt}{2.6ex plus .6ex minus .2ex}{1.2ex}

\titleformat{\subsection}[hang]
  {\normalfont\sffamily\large\bfseries\color{lnink}}
  {\color{lnblue}\thesubsection}{0.6em}{}
\titlespacing*{\subsection}{0pt}{2.2ex plus .5ex minus .2ex}{0.8ex}

\titleformat{\subsubsection}[runin]
  {\normalfont\sffamily\bfseries\color{lnink}}
  {\color{lnblue}\thesubsubsection}{0.55em}{}[.]
\titlespacing*{\subsubsection}{0pt}{1.7ex plus .3ex}{0.9em}

\titleformat{\paragraph}[runin]
  {\normalfont\sffamily\bfseries\color{lnink}}{}{0pt}{}[.]

\assignpagestyle{\chapter}{plain}

% ---------------------------------------------------------------------------
% 7. Running heads and footers
% ---------------------------------------------------------------------------
\RequirePackage{fancyhdr}
\renewcommand{\chaptermark}[1]{\markboth{\thechapter\enspace #1}{}}
\renewcommand{\sectionmark}[1]{\markright{\thesection\enspace #1}}

\newcommand{\ln@headfont}{\sffamily\small}
\newcommand{\ln@headmark}[1]{\ln@headfont\color{lnmuted}#1}

\fancypagestyle{lnmain}{%
  \fancyhf{}%
  \renewcommand{\headrulewidth}{0.4pt}%
  \renewcommand{\headrule}{%
    \ifdim\headrulewidth>\z@
      \hbox to\headwidth{\color{lnsoft}\leaders\hrule height\headrulewidth\hfill}%
    \fi}%
  \ifln@twoside
    \fancyhead[LE]{\ln@headmark{\nouppercase{\leftmark}}}%
    \fancyhead[RO]{\ln@headmark{\ifdefempty{\rightmark}{\leftmark}{\rightmark}}}%
  \else
    \fancyhead[L]{\ln@headmark{\nouppercase{\leftmark}}}%
    \fancyhead[R]{\ln@headmark{\ifdefempty{\rightmark}{\leftmark}{\rightmark}}}%
  \fi
  \fancyfoot[C]{\sffamily\small\color{lnblue}\thepage}%
}
\fancypagestyle{plain}{%
  \fancyhf{}%
  \renewcommand{\headrulewidth}{0pt}%
  \fancyfoot[C]{\sffamily\small\color{lnblue}\thepage}%
}
\pagestyle{lnmain}

% ---------------------------------------------------------------------------
% 8. Table of contents
% ---------------------------------------------------------------------------
\RequirePackage{tocloft}
\renewcommand{\cftchapfont}{\sffamily\bfseries\color{lnink}}
\renewcommand{\cftchappagefont}{\sffamily\bfseries\color{lnblue}}
\renewcommand{\cftsecfont}{\normalfont\color{lnink}}
\renewcommand{\cftsecpagefont}{\color{lnmuted}}
\renewcommand{\cftsubsecfont}{\small\normalfont\color{lnmuted}}
\renewcommand{\cftsubsecpagefont}{\small\color{lnmuted}}
\renewcommand{\cftchapleader}{\cftdotfill{\cftdotsep}}
\renewcommand{\cftsecleader}{\cftdotfill{\cftdotsep}}
\setlength{\cftbeforechapskip}{1.1em}
\setlength{\cftbeforesecskip}{0.35ex}
\renewcommand{\cftchapindent}{0pt}
\renewcommand{\cftsecindent}{1.6em}
\renewcommand{\cftsubsecindent}{3.4em}
\renewcommand{\contentsname}{Contents}
\setcounter{tocdepth}{1}
\setlength{\emergencystretch}{2em}
\let\ln@tableofcontents\tableofcontents
\renewcommand{\tableofcontents}{\ln@tableofcontents\thispagestyle{plain}}

% ---------------------------------------------------------------------------
% 9. Boxed environments
% ---------------------------------------------------------------------------
\RequirePackage[most]{tcolorbox}

\tcbset{
  ln/rulebox/.style={
    enhanced, breakable,
    frame hidden, boxrule=0pt, arc=1.5pt, outer arc=1.5pt,
    left=10pt, right=10pt, top=6pt, bottom=6pt,
    before skip=9pt, after skip=9pt,
    fonttitle=\sffamily\bfseries\small,
    attach title to upper={.\ },
    colback=lnblue!4, coltitle=lnblue,
    borderline west={2.2pt}{0pt}{lnblue}
  },
  ln/panel/.style={
    enhanced, breakable,
    frame hidden, boxrule=0pt, arc=2pt, outer arc=2pt,
    left=12pt, right=12pt, top=8pt, bottom=8pt,
    before skip=10pt, after skip=10pt,
    colback=lnpaper,
    borderline north={0.6pt}{0pt}{lnsoft},
    borderline south={0.6pt}{0pt}{lnsoft}
  }
}

% --- Theorem family (shared counter, numbered by chapter) ------------------
\theoremstyle{plain}
\newtheorem{theorem}{Theorem}[chapter]
\newtheorem{proposition}[theorem]{Proposition}
\newtheorem{lemma}[theorem]{Lemma}
\newtheorem{corollary}[theorem]{Corollary}
\theoremstyle{definition}
\newtheorem{definition}[theorem]{Definition}
\newtheorem{example}[theorem]{Example}
\newtheorem{conjecture}[theorem]{Conjecture}
\theoremstyle{remark}
\newtheorem{remark}[theorem]{Remark}
\newtheorem{observation}[theorem]{Observation}

\newcommand{\ln@thmtitle}[3]{#1~#2\IfValueT{#3}{\ \textrm{\mdseries\itshape(#3)}}}

\RenewDocumentEnvironment{theorem}{o}
  {\refstepcounter{theorem}%
   \begin{tcolorbox}[ln/rulebox, fontupper=\itshape,
     title={\ln@thmtitle{Theorem}{\thetheorem}{#1}}]}
  {\end{tcolorbox}}
\RenewDocumentEnvironment{proposition}{o}
  {\refstepcounter{theorem}%
   \begin{tcolorbox}[ln/rulebox, fontupper=\itshape,
     title={\ln@thmtitle{Proposition}{\thetheorem}{#1}}]}
  {\end{tcolorbox}}
\RenewDocumentEnvironment{lemma}{o}
  {\refstepcounter{theorem}%
   \begin{tcolorbox}[ln/rulebox, fontupper=\itshape,
     title={\ln@thmtitle{Lemma}{\thetheorem}{#1}}]}
  {\end{tcolorbox}}
\RenewDocumentEnvironment{corollary}{o}
  {\refstepcounter{theorem}%
   \begin{tcolorbox}[ln/rulebox, fontupper=\itshape,
     title={\ln@thmtitle{Corollary}{\thetheorem}{#1}}]}
  {\end{tcolorbox}}
\RenewDocumentEnvironment{conjecture}{o}
  {\refstepcounter{theorem}%
   \begin{tcolorbox}[ln/rulebox, fontupper=\itshape,
     title={\ln@thmtitle{Conjecture}{\thetheorem}{#1}}]}
  {\end{tcolorbox}}

\RenewDocumentEnvironment{definition}{o}
  {\refstepcounter{theorem}%
   \begin{tcolorbox}[ln/rulebox, colback=lnteal!5,
     coltitle=lnteal, borderline west={2.2pt}{0pt}{lnteal},
     title={\ln@thmtitle{Definition}{\thetheorem}{#1}}]}
  {\end{tcolorbox}}
\RenewDocumentEnvironment{example}{o}
  {\refstepcounter{theorem}%
   \begin{tcolorbox}[ln/rulebox, colback=lncopper!5,
     coltitle=lncopper, borderline west={2.2pt}{0pt}{lncopper},
     title={\ln@thmtitle{Example}{\thetheorem}{#1}}]}
  {\end{tcolorbox}}

\RenewDocumentEnvironment{remark}{o}
  {\refstepcounter{theorem}%
   \begin{tcolorbox}[ln/rulebox, colback=lnmuted!6,
     coltitle=lnmuted, borderline west={2.2pt}{0pt}{lnmuted},
     title={\ln@thmtitle{Remark}{\thetheorem}{#1}}]}
  {\end{tcolorbox}}
\RenewDocumentEnvironment{observation}{o}
  {\refstepcounter{theorem}%
   \begin{tcolorbox}[ln/rulebox, colback=lnmuted!6,
     coltitle=lnmuted, borderline west={2.2pt}{0pt}{lnmuted},
     title={\ln@thmtitle{Observation}{\thetheorem}{#1}}]}
  {\end{tcolorbox}}

% --- Proof ----------------------------------------------------------------
\renewcommand{\qedsymbol}{\ensuremath{\color{lnblue}\square}}
\RenewDocumentEnvironment{proof}{o}
  {\par\pushQED{\qed}%
   \normalfont\topsep6\p@\@plus6\p@\relax
   \trivlist
   \item[\hskip\labelsep
     {\sffamily\bfseries\color{lnblue}\IfValueTF{#1}{#1}{\proofname}\@addpunct{.}}]\ignorespaces}
  {\popQED\endtrivlist\@endpefalse}

% --- Discussion boxes -----------------------------------------------------
\newtcolorbox{keyidea}[1][]{ln/rulebox,
  title={Key idea\ifblank{#1}{}{: #1}}, fontupper=\normalfont}

\newtcolorbox{caution}[1][]{ln/rulebox, colback=lncopper!5,
  coltitle=lncopper, borderline west={2.2pt}{0pt}{lncopper},
  title={Caution\ifblank{#1}{}{: #1}}}

\newtcolorbox{history}[1][]{ln/rulebox, colback=lnmuted!6,
  coltitle=lnmuted, borderline west={2.2pt}{0pt}{lnmuted},
  title={Historical note\ifblank{#1}{}{: #1}}}

% ---------------------------------------------------------------------------
% 10. Marginal notes
% ---------------------------------------------------------------------------
\RequirePackage{marginnote}
\newcounter{sidenote}
\@addtoreset{sidenote}{chapter}
\newcommand{\sidenote}[1]{%
  \refstepcounter{sidenote}%
  \marginnote{\raggedright\footnotesize\sffamily
    \textcolor{lnblue}{\bfseries\thesidenote}\enspace
    \textcolor{lnmuted}{#1}}}
\newcommand{\graffito}[1]{%
  \marginnote{\raggedright\footnotesize\itshape\color{lnmuted}#1}}

% ---------------------------------------------------------------------------
% 11. Title-page metadata and title page
% ---------------------------------------------------------------------------
\newcommand{\ln@subtitle}{}
\newcommand{\ln@course}{}
\newcommand{\ln@affiliation}{}
\newcommand{\ln@version}{}
\newcommand{\ln@seriesname}{Lecture Notes}
\newcommand{\subtitle}[1]{\gdef\ln@subtitle{#1}}
\newcommand{\course}[1]{\gdef\ln@course{#1}}
\newcommand{\affiliation}[1]{\gdef\ln@affiliation{#1}}
\newcommand{\version}[1]{\gdef\ln@version{#1}}
\newcommand{\seriesname}[1]{\gdef\ln@seriesname{#1}}

\renewcommand{\maketitle}{%
  \begin{titlepage}
    \thispagestyle{empty}%
    \hypersetup{pageanchor=false}%
    \raggedright
    {\color{lnblue}\rule{\linewidth}{2pt}}\par
    \vspace{0.7em}
    {\sffamily\small\bfseries\color{lnblue}\MakeUppercase{\ln@seriesname}}\hfill
    {\sffamily\small\color{lnmuted}\ln@course}\par
    \vspace{0.5em}
    {\color{lnsoft}\rule{\linewidth}{0.4pt}}\par
    \vspace*{0.20\textheight}
    {\sffamily\bfseries\fontsize{36}{42}\selectfont\color{lnink}\@title\par}
    \ifdefempty{\ln@subtitle}{}{%
      \vspace{0.9em}{\Large\itshape\color{lnmuted}\ln@subtitle\par}}
    \vspace{1.3em}
    {\color{lnblue}\rule{0.22\linewidth}{1.2pt}}\par
    \vspace{1.3em}
    {\begingroup
     \def\and{\endgraf\vspace{0.35em}\noindent}%
     \large\sffamily\color{lnink}\@author\par
     \endgroup}
    \vfill
    {\color{lnsoft}\rule{\linewidth}{0.4pt}}\par
    \vspace{0.6em}
    {\sffamily\small\color{lnmuted}\ln@affiliation\par}
    \vspace{0.35em}
    {\sffamily\small\color{lnmuted}%
     \ifdefempty{\ln@version}{}{\ln@version\quad}\@date\par}
  \end{titlepage}
  \hypersetup{pageanchor=true}%
  \clearpage
}

% ---------------------------------------------------------------------------
% 12. Chapter helpers
% ---------------------------------------------------------------------------
\newcommand{\frontchapter}[1]{%
  \chapter*{#1}%
  \thispagestyle{plain}%
  \phantomsection
  \addcontentsline{toc}{chapter}{#1}%
  \markboth{#1}{}}

\newcommand{\chapterquote}[2]{%
  \begin{flushright}
    \begin{minipage}{0.82\linewidth}
      \raggedleft\itshape #1\par
      \vspace{0.5ex}
      {\upshape\small\color{lnmuted}--- #2\par}
    \end{minipage}
  \end{flushright}
  \vspace{0.8em}}

\newcommand{\chapterabstract}[1]{%
  \begin{tcolorbox}[ln/panel]
    \sffamily\bfseries\small\color{lnblue}Overview\par
    \vspace{0.35em}
    {\normalfont\small #1}
  \end{tcolorbox}}

% ---------------------------------------------------------------------------
% 13. Hyperlinks and cross-references
% ---------------------------------------------------------------------------
\RequirePackage{hyperref}
\hypersetup{
  colorlinks=true,
  linkcolor=lnblue, citecolor=lnteal, urlcolor=lncopper,
  linktoc=all, bookmarksnumbered=true,
  pdfcreator={lecturenote.cls}
}
\RequirePackage[nameinlink,capitalise,noabbrev]{cleveref}

\crefname{chapter}{chapter}{chapters}
\crefname{section}{section}{sections}
\crefname{subsection}{subsection}{subsections}
\crefname{figure}{figure}{figures}
\crefname{table}{table}{tables}
\crefname{equation}{equation}{equations}
\crefname{theorem}{theorem}{theorems}
\crefname{proposition}{proposition}{propositions}
\crefname{lemma}{lemma}{lemmas}
\crefname{corollary}{corollary}{corollaries}
\crefname{conjecture}{conjecture}{conjectures}
\crefname{definition}{definition}{definitions}
\crefname{example}{example}{examples}
\crefname{remark}{remark}{remarks}
\crefname{observation}{observation}{observations}

% ---------------------------------------------------------------------------
% 14. Draft mode
% ---------------------------------------------------------------------------
\ifln@draft
  \overfullrule=4pt
  \RequirePackage{draftwatermark}
  \SetWatermarkText{DRAFT}
  \SetWatermarkLightness{0.9}
  \SetWatermarkScale{0.45}
\fi

\endinput
