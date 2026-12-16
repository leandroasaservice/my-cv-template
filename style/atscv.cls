% The ats layout: one plain column that applicant tracking systems can read. No icons,
% tables or bars.
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{atscv}[2026/12/15 A plain CV for applicant tracking systems]

\LoadClass[10pt,a4paper]{article}
\RequirePackage[hmargin=1.5cm,vmargin=1.1cm]{geometry}
\RequirePackage[T1]{fontenc}
\RequirePackage{tgtermes}
\RequirePackage{titlesec}
\RequirePackage{enumitem}
\RequirePackage{pgffor}
\RequirePackage{xstring}
\RequirePackage[hidelinks]{hyperref}
\urlstyle{same}

% Store which character each glyph is, so that copied text is right.
\input{glyphtounicode}
\pdfgentounicode=1

% To make room on the page, change this size (letters, then lines) or the margins above.
\renewcommand{\normalsize}{\fontsize{9.9}{11.3}\selectfont}
\pagestyle{empty}
\setlength{\parindent}{0pt}
\AtBeginDocument{%
\normalsize%
\raggedright%
\hyphenpenalty=10000 % a hyphenated keyword cannot be found
}

% ---------------------------------------------------------------------------
% Section headings: capitals, with a line across the page
\newcommand{\cvruled}[1]{\leavevmode\rlap{\rule[-2.5pt]{\linewidth}{0.5pt}}\MakeUppercase{#1}}
\titleformat{\section}{\bfseries}{}{0em}{\cvruled}
\titlespacing*{\section}{0pt}{5pt}{3pt}

% ---------------------------------------------------------------------------
% Header
\newcommand{\headername}[2]{{\large\bfseries\MakeUppercase{#1 #2}}\\}
\newcommand{\jobdescription}[1]{#1\\}
\newcommand{\getgreyishblackfont}{}

% A list of icon/text. Only the text is printed.
\newcommand{\headersymbols}[1]{%
\def\cvseparator{}%
\foreach \cvicon/\cvtext in {#1}{%
\ifx\cvtext\empty\else\cvseparator\ignorespaces\cvtext\gdef\cvseparator{ -- }\fi}%
}

% Print the address without https://, www. and the last slash, because a parser may not
% see where a link goes.
\newcommand{\cvprofile}[2]{%
\StrDel{#1}{https://}[\cvurl]%
\StrDel{\cvurl}{www.}[\cvurl]%
\IfEndWith{\cvurl}{/}{\StrGobbleRight{\cvurl}{1}[\cvurl]}{}%
\href{#1}{\cvurl}%
}

% ---------------------------------------------------------------------------
% The commands that content/ uses. style/pastelcv.sty explains their arguments.
\newcommand{\cvheading}[3]{\section*{#3}}

\newlist{cvpoints}{itemize}{1}
\setlist[cvpoints]{label=\textbullet,leftmargin=1.5em,labelsep=0.8em,nosep}
\newcommand{\point}[1]{\item #1}

% Push what follows to the right margin. The gap is filled with real spaces, because
% without them some parsers separate the dates from their job.
\pdfmapline{=pdftexspace <pdftexspace.pfb}
\newcommand{\cvgap}{\leaders\hbox to 2.5pt{\pdffakespace\hss}\hfill}

% \cventry{organisation}{place}{role}{dates}{points}, kept together on one page
\newcommand{\cventry}[5]{{\samepage%
\textbf{\MakeUppercase{#1}}\cvgap #2\\*
\textbf{\textit{#3}}\cvgap #4
\begin{cvpoints}#5\end{cvpoints}}}

\newcommand{\cvevent}[5]{\cventry{#3}{#4}{#2}{\cvdates{#1}}{#5}\pagebreak[0]\vspace{3pt}}
\newcommand{\cvdegree}[5]{\cventry{#4}{}{#2, #3}{#1}{#5}\pagebreak[0]\vspace{3pt}}

% 2024--26 becomes 2024 -- 2026, and 2022 stays the same.
\newcommand{\cvdates}[1]{\cvsplitdates#1----\relax}
\def\cvsplitdates#1--#2--#3\relax{#1\ifx\relax#2\relax\else\ -- 20#2\fi}

% One point per year, so keep the certificates sorted by year.
\newcommand{\cert}[3]{%
\def\cvyear{#1}%
\ifx\cvyear\cvlastyear; \else\item \textbf{#1:} \fi%
\gdef\cvlastyear{#1}%
\href{#3}{#2}\ignorespaces}

\newcommand{\skillgroup}[2]{\textbf{#1:} #2\par}

\newenvironment{cvevents}{}{}
\newenvironment{cvdegrees}{}{}
\newenvironment{cvcerts}{\gdef\cvlastyear{}\begin{cvpoints}}{\end{cvpoints}}
