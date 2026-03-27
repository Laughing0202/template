%%
%% This is file `xugudoctmp.cls',
%% 
%% For the copyright see the source file.
%% 
%% Any modified versions of this file must be renamed
%% with new filenames distinct from xugudoctmp.cls.
%% 
%% This generated file may be distributed as long as the
%% original source files, as listed above, are part of the
%% same distribution. (The sources need not necessarily be
%% in the same archive or directory.)
%----------------------------------------------------------------------------------------
%	  基本信息
%----------------------------------------------------------------------------------------
% 检查编译引擎，要求使用 \XeLaTeX。
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{../cls/xugudoctmp}
[2020/04/14 Chengdu Xugu Weiye Company Document LaTex Template]
\RequirePackage{ifxetex}
\RequireXeTeX
%----------------------------------------------------------------------------------------
%	  定义选项
%----------------------------------------------------------------------------------------
\RequirePackage{kvdefinekeys}
\RequirePackage{kvsetkeys}
\RequirePackage{kvoptions}
% 设置使用 {key=value} 方式定义选项，包括documentclass参数选项和xugusetup.tex的选项
% \kvsetkeys允许用户指定一个处理未知选项的处理程序。可以使用活动逗号和等号。
\SetupKeyvalOptions{
	family=xugu,
	prefix=xugu@,
	setkeys=\kvsetkeys}
\newcommand\xugu@error[1]{%
	\ClassError{xugudoctmp} {#1} {}
}
% 提供一个\thusetup命令支持key-value的方式来设置。% 定义 xugusetup接口。
% \thusetup 会将 ⟨value⟩ 存到 \thu@⟨key⟩，但是宏的名字包含“-”这样的特殊字符时不方便直接调用，
% 比如 key = math-style，这时可以用 name 设置 ⟨key⟩ 的别称，
% 比如key = math@style，这样就可以通过 \xugu@math@style 来引用。
% default 是定义该⟨key⟩ 时默认的值，缺省为空。
\newcommand\xugusetup{%
	\kvsetkeys{xugu}%
}
\newcommand\xugu@define@key[1]{%
	\kvsetkeys{xugu@key} {#1}% 例:xugu@type
}
% 用key=xalue的方式定义以下接口
% \xugu@define@key{
% 	<key> = {
% 		name = <name>,
% 		choices = {
% 		<choice1>,
%		 <choice2>,
% 		},
% 		default = <default>,
% 		code = <code>,
% 	},
% }
% 其中 choices 设置允许使用的值，默认为第一个（或者 ⟨default⟩）；
% ⟨code⟩ 是相应的内容被设置时执行的代码。
% 初始化key中的选项name/choices/default/code
\kv@set@family@handler{xugu@key}{% \xugu@define@key有很多key分支
	\@namedef{xugu@#1@@name}{#1}% key为type时定义xugu@type的小项name->xugu@type,language以此类推
	\def\xugu@@default{}%
	\def\xugu@@choices{}%
	\kv@define@key{xugu@value}{name}{%
		\@namedef{xugu@#1@@name}{##1}%
	}%
	\kv@define@key{xugu@value}{code}{%
		\@namedef{xugu@#1@@code}{##1}%
	}%
% 由于在定义接口时，{xugu@key@@code} 不一定有定义，
% 而且在文档类/宏包中还有可能对该 |key| 的 |code| 进行添加。
% 所以{xugu@\meta{key}@@code} 会检查如果在定义文档类/宏包时则推迟执行，否则立即执行
	\@namedef{xugu@#1@@check}{}%
	\@namedef{xugu@#1@@code}{}%
	\@namedef{xugu@#1@@hook}{%
		\expandafter\ifx\csname\@currname.\@currext-h@@k\endcsname\relax
		\@nameuse{xugu@#1@@code}%
		\else
		\AtEndOfClass{%
			\@nameuse{xugu@#1@@code}%
		}%
		\fi
	}%
% 保存下 |choices = {}| 定义的内容，在定义 {xugu@name} 后再执行。
	\kv@define@key{xugu@value}{choices}{%
		\def\xugu@@choices{##1}%
		\@namedef{xugu@#1@@reset}{}%
		\@namedef{xugu@#1@@check}{%
			\@ifundefined{%
				ifxugu@\@nameuse{xugu@#1@@name}@\@nameuse{xugu@\@nameuse{xugu@#1@@name}}%
			}{%
				\xugu@error{Invalid value "#1 = \@nameuse{xugu@\@nameuse{xugu@#1@@name}}"}%
			}%
			\@nameuse{xugu@#1@@reset}%
			\@nameuse{xugu@\@nameuse{xugu@#1@@name}@\@nameuse{xugu@\@nameuse{xugu@#1@@name}}true}%
		}%
	}%
	\kv@define@key{xugu@value}{default}{% 先把默认值赋值给choise
		\def\xugu@@default{##1}%
	}%
	\kvsetkeys{xugu@value}{#2}%
	\@namedef{xugu@\@nameuse{xugu@#1@@name}}{}%
	\kv@set@family@handler{xugu@choice}{% xugu@key有很多choise分支
		\ifx\xugu@@default\@empty
		\def\xugu@@default{##1}%
		\fi
		\expandafter\newif\csname ifxugu@\@nameuse{xugu@#1@@name}@##1\endcsname
		\expandafter\g@addto@macro\csname xugu@#1@@reset\endcsname{%
			\@nameuse{xugu@\@nameuse{xugu@#1@@name}@##1false}%
		}%
	}%
	\kvsetkeys@expandafter{xugu@choice}{\xugu@@choices}%
	\expandafter\let\csname xugu@\@nameuse{xugu@#1@@name}\endcsname\xugu@@default
	\expandafter\ifx\csname xugu@\@nameuse{xugu@#1@@name}\endcsname\@empty\else
	\@nameuse{xugu@#1@@check}%
	\@nameuse{xugu@#1@@hook}%
	\fi
	\kv@define@key{xugu}{#1}{%
		\@namedef{xugu@\@nameuse{xugu@#1@@name}}{##1}%
		\@nameuse{xugu@#1@@check}%
		\@nameuse{xugu@#1@@hook}%
	}%
}
% 定义接口向 |key| 添加 |code|：
\newcommand\xugu@addto[2]{%
	\expandafter\g@addto@macro\csname xugu@#1@@code\endcsname{#2}%
}
% 定义文档类型，xugu@type@internal 和 xugu@type@external
%             xugu@language@chinese
\xugu@define@key{
	language = {
		choices = {
		chinese,
		english,
		},
		default=chinese,
	},
	type = {
		choices = {
		internal,
		external,
		},
		default=internal,
	},
	object = {
		choices = {
		xugutsdb,
		xugudb,
		yourongdb,
		shentongdb,
		caedb
		},
		default=xugudb,
	}
}
%----------------------------------------------------------------------------------------
%	  装载宏包
%----------------------------------------------------------------------------------------
% {raggedbottom}选项默认打开果不开启这个选项，会出现一页中尽量上下对齐，段的间距大。
% 如果开启，尽量使段间距保持一致，页面底部出现空白。
\DeclareBoolOption[true]{raggedbottom}
% 将选项传递给ctexbook
\DeclareDefaultOption{\PassOptionsToClass{\CurrentOption}{ctexbook}}
% 解析用户传递过来的选项，并加载{ctexbook}，setkeys=\kvsetkeys 传输语句
\ProcessKeyvalOptions*
% 使用ctexbook类，优于调用ctex宏包。
\PassOptionsToPackage{quiet}{xeCJK}
\LoadClass[a4paper,openany,UTF8,zihao=-4,scheme=plain]{ctexbook}
% 引用的宏包和相应的定义
\RequirePackage{etoolbox}
\RequirePackage{xparse}
% AmSTeX宏包，用来排版公式。
\RequirePackage{amsmath}
% 用unicode-math处理数学字体
\RequirePackage{unicode-math}
% 图形支持宏包
\RequirePackage{graphicx}
% 并排图形。\pkg{subfigure}、\pkg{subfig} 已经不再推荐，用新的 \pkg{subcaption}。
% 浮动图形和表格标题样式。\pkg{caption2} 已经不推荐使用，采用新的 \pkg{caption}。
\RequirePackage[labelformat=simple]{subcaption}
% {pdfpages} 宏包便于我们插入扫描后的授权说明和声明页 PDF 文档。
\RequirePackage{pdfpages}
\includepdfset{fitpaper=true}
% 更好的列表环境
\RequirePackage[shortlabels]{enumitem}
\RequirePackage{environ}
% 禁止 \LaTeX{} 自动调整多余的页面底部空白，并保持脚注仍然在底部，脚注按页编号。
\ifxugu@raggedbottom
  \RequirePackage[bottom,perpage,hang]{footmisc}
  \raggedbottom
\else
  \RequirePackage[perpage,hang]{footmisc}
\fi
% 利用 \pkg{xeCJKfntef} 实现汉字的下划线和盒子内两段对齐，并可以避免
% \cs{makebox}\oarg{width}\oarg{s} 可能产生的 underful boxes。
\RequirePackage{xeCJKfntef}
% 脚注按页编号。
\ifxugu@raggedbottom
\RequirePackage[bottom,perpage,hang]{footmisc}
\raggedbottom
\else
\RequirePackage[perpage,hang]{footmisc}
\fi
% 利用{xeCJKfntef} 实现汉字的下划线和盒子内两段对齐，并可以避免
% {makebox}\oarg{width}\oarg{s} 可能产生的 underful boxes。
\RequirePackage{enumitem} % 导入 enumitem 宏包
%\setlist[itemize]{label=$\bullet$, font=\normalsize} % 设置 itemize 环境的默认样式
\usepackage{pifont}
\newcommand{\customlabelone}{\raisebox{0.15ex}{\scalebox{1}{$\bullet$}}}
\newcommand{\customlabeltwo}{\raisebox{0.35ex}{\scalebox{0.5}{\ding{110}}}}
\newcommand{\customlabelthree}{\raisebox{-0.1ex}{\scalebox{1.5}{$\circ$}}}
\newcommand{\mybullet}{\raisebox{0.15ex}{$\bullet$}\hspace{0.5em}}
% 设置全局无序列表样式
\setlist[itemize,1]{label=\customlabelone, labelsep=0.5em, itemsep=0.1em, topsep=0em,  leftmargin=1.5em}
\setlist[itemize,2]{label=\customlabeltwo, labelsep=0.5em, itemsep=0.1em, topsep=0em, leftmargin=1em}
\setlist[itemize,3]{label=\customlabelthree, labelsep=0.5em, itemsep=0.1em, topsep=0em, leftmargin=1em}
\RequirePackage{xeCJKfntef}
% 表格控制
\RequirePackage{array}
\setlength{\arrayrulewidth}{1pt}%设置表格线宽1pt
%\setlength{\tabcolsep}{0.2cm}%设置表格列间距
% 使用三线表：\cs{toprule}，\cs{midrule}，\cs{bottomrule}。
\RequirePackage{booktabs}
% 表格颜色所需宏包，放到lstlisting宏包前，不然会起冲突
\RequirePackage{colortbl}
\RequirePackage{xcolor}
\definecolor{lightgray}{gray}{.9}% 浅灰色做背景灰色，gray灰色较深，适合字体灰色。
\definecolor{lgrayblue}{HTML}{a1b2d3}
\definecolor{grayblue}{HTML}{7e91b4}
\definecolor{white}{HTML}{FFFAFA}
% 参考文献引用宏包。
\RequirePackage[sort&compress]{natbib}
\RequirePackage{bibunits}
% 引用seqsplit宏包使用\seqsplit命令解决长串字符不自动换行问题
\RequirePackage{seqsplit}
\RequirePackage{url}
% 设置 url 样式，与上下文一致
\urlstyle{same}
% 使用 \pkg{xurl} 的方法，增加 URL 可断行的位置。
\g@addto@macro\UrlBreaks{%
	\do0\do1\do2\do3\do4\do5\do6\do7\do8\do9%
	\do\A\do\B\do\C\do\D\do\E\do\F\do\G\do\H\do\I\do\J\do\K\do\L\do\M
	\do\N\do\O\do\P\do\Q\do\R\do\S\do\T\do\U\do\V\do\W\do\X\do\Y\do\Z
	\do\a\do\b\do\c\do\d\do\e\do\f\do\g\do\h\do\i\do\j\do\k\do\l\do\m
	\do\n\do\o\do\p\do\q\do\r\do\s\do\t\do\u\do\v\do\w\do\x\do\y\do\z
}
\Urlmuskip=0mu plus 0.1mu
% 宏包冲突
\RequirePackage{filehook}
\newcommand\thu@package@conflict[2]{
  \AtBeginOfPackageFile*{#2}{
    \thu@error{The "#2" package is incompatible with required "#1"}
  }
}
%----------------------------------------------------------------------------------------
%	  页面设置
%----------------------------------------------------------------------------------------
\RequirePackage{geometry}
\geometry{
	a4paper, % 210 * 297mm
	nomarginpar,
}
% 正文页边距
\newgeometry{
	top     = 2.04cm,
	bottom  = 2.04cm,
	hmargin = 1.7cm,%1.7cm,
}
% 利用 fancyhdr 设置页眉页脚
\RequirePackage{fancyhdr} 
% 定义三种页眉页脚格式：\pagestyle{...}风格中调用xugu@empty或...
% \begin{itemize}
% \item \texttt{xugu@empty}：页眉页脚都没有
% \item \texttt{xugu@plain}：只显示页脚的页码。\chapter自动调用\thispagestyle\{xugu@plain\}
% \item \texttt{xugu@headings}：页眉页脚同时显示。
% % 设置页眉 (head)
%\fancyhead[RE]{\leftmark} % 在偶数页的右侧显示章名
%\fancyhead[LO]{\rightmark} % 在奇数页的左侧显示小节名
%\fancyhead[LE,RO]{~\thepage~} % 在偶数页的左侧，奇数页的右侧显示页码
% 设置xugu@empty 的属性
\fancypagestyle{xugu@empty}{%
	\fancyhf{} % 清空当前设置
	\renewcommand{\headrulewidth}{0pt}  % 页眉中装饰分割线宽度为0pt
	\renewcommand{\footrulewidth}{0pt}} % 0pt表示取消页脚中装饰分割线
% 设置xugu@plain 的属性
\fancypagestyle{xugu@plain}{%
	\fancyhf{} % 清空当前设置
	\fancyhead{}
	\fancyfoot[C]{\wuhao\thepage} % 在页脚右侧R(居中C,左侧L)位置添加页码（页码格式）
	\renewcommand{\headrulewidth}{0pt}
	\renewcommand{\footrulewidth}{0pt}}
% 设置xugu@headings 的属性
\fancypagestyle{xugu@headings}{%
	\fancyhf{} % 清空当前设置
	\fancyhead{}
	\fancyhead[R]{
		\ifxugu@object@xugudb %\includegraphics[width=0.75cm]{基础logo组合.png}\fi
		    \ifxugu@type@internal\heiti\else\heiti\fi
		    \wuhao\leftmark\fi
		\ifxugu@object@caedb
			\ifxugu@type@internal\heiti\else\heiti\fi
			\wuhao\leftmark\fi
		\ifxugu@object@xugutsdb
			\ifxugu@type@internal\heiti\else\heiti\fi
			\wuhao\leftmark\fi
		\ifxugu@object@yourongdb
			\ifxugu@type@internal\heiti\else\heiti\fi
			\wuhao\leftmark\fi
		\ifxugu@object@shentongdb\includegraphics[width=0.6cm]{shentonglogoR.png}\fi
	}%\leftmark %章标题做页眉 
	\fancyhead[L]{%
		%\ifxugu@object@xugudb\includegraphics[height=0.38cm]{externalp2}\fi
		\ifxugu@object@yourongdb\includegraphics[height=0.38cm]{youronglogo}\fi
		\ifxugu@object@shentongdb\includegraphics[height=0.38cm]{shentonglogoL}\fi
		%\hspace{1bp}
		\xugu@headertitle
	}
	%\fancyhead[R]{\includegraphics[width=0.72cm]{xugulogo}} %页眉右侧L显示xugu的logo，会影响chapter的段前距离
	\fancyfoot{}
	\renewcommand{\headrulewidth}{0.4pt}
	\ifxugu@type@internal
	\fancyfoot[R]{\wuhao\thepage}
	\fancyfoot[L]{\xugu@footertitle}
	\renewcommand{\footrulewidth}{0.4pt}
	\else
	\fancyfoot[R]{\wuhao\thepage}
	\fancyfoot[L]{\xugu@footertitle}
	\renewcommand{\footrulewidth}{0.4pt}
	\fi}
% 页眉有大于默认的最大高度12pt，可能导致页面布局不一致，所以把页眉最大高度调为25
\setlength{\headheight}{26pt} 
\newcommand{\xugu@headertitle}{
	\wuhao\ifxugu@type@internal\heiti\else\heiti\fi
	\ifxugu@language@chinese\xugu@header
	\else\xugu@header@en
	\fi
}
\newcommand{\xugu@footertitle}{
	\wuhao\ifxugu@type@internal\heiti\else\heiti\fi
	\ifxugu@language@chinese\xugu@footer
	\else\xugu@footer@en
	\fi
}
%----------------------------------------------------------------------------------------
%	  主文档格式
%----------------------------------------------------------------------------------------
%%%%%%%%%%%% three matter %%%%%%%%%%%%%
% 对于 openright 选项，必须保证章首页右开，且如果前章末页无内容须清空其页眉页脚。
\let\xugu@cleardoublepage\cleardoublepage
\newcommand{\xugu@clearemptydoublepage}{%
	\clearpage{\pagestyle{xugu@empty}\xugu@cleardoublepage}}
\let\cleardoublepage\xugu@clearemptydoublepage
% 重定义前言格式
\renewcommand{\frontmatter}{
	\newgeometry{
		top     = 2.04cm,
		bottom  = 2.04cm,
		hmargin = 1.7cm,%1.7cm,
	}
	\pagestyle{xugu@headings}
	\pagenumbering{Roman}%
	\setcounter{page}{1}
	\null\vskip0.2cm
	\markboth{前言}{}
	\frontname
	\heiti
	\xiaosi[2.0]\vspace{10pt}
	\setcounter{page}{1}
}

\newcommand{\frontname}{
	% 前言标题，雅黑小初加粗居中
	\leftline{\heiti\xiaochu\ifxugu@language@chinese\bfseries{前言}\else\bfseries{FRONTMATTER}\fi}
}
% 重定义正文格式
\renewcommand\mainmatter{%
	\if@openright\cleardoublepage\else\clearpage\fi
	\@mainmattertrue
	\pagenumbering{arabic}
	\pagestyle{xugu@headings}
}
% 重定义后记格式
\renewcommand\backmatter{%
	\if@openright\cleardoublepage\else\clearpage\fi
	\@mainmattertrue
}

%%%%%%%%%%%% 配置字体 %%%%%%%%%%%%%
% 使用fontspec配置字体,定义字体集命令\fontset
\newcommand\xugu@fontset{\csname g__ctex_fontset_tl\endcsname}
% ifthenelse{condition}{肯定true}{否定fault}，如果xugu的字符集fontset是fandol，则..，否则..
\ifthenelse{\equal{\xugu@fontset}{fandol}}{
	\setmainfont[
	Extension      = .otf,
	UprightFont    = *-regular,
	BoldFont       = *-bold,
	ItalicFont     = *-italic,
	BoldItalicFont = *-bolditalic,
	]{texgyretermes}
	\setsansfont[
	Extension      = .otf,
	UprightFont    = *-regular,
	BoldFont       = *-bold,
	ItalicFont     = *-italic,
	BoldItalicFont = *-bolditalic,
	]{texgyreheros}
	\setmonofont[
	Extension      = .otf,
	UprightFont    = *-regular,
	BoldFont       = *-bold,
	ItalicFont     = *-italic,
	BoldItalicFont = *-bolditalic,
	Scale          = MatchLowercase,
	]{texgyrecursor}
}{
	\setmainfont{Arial}
	\setsansfont{Arial}
	\ifthenelse{\equal{\xugu@fontset}{mac}}{%如果字符集为mac的
		\setmonofont[Scale=MatchLowercase]{Menlo}
	}{
		\setmonofont[Scale=MatchLowercase]{Courier New}
	}
}
% 使用 unicode-math 配置数学字体
\unimathsetup{
	math-style = ISO,
	bold-style = ISO,
	nabla      = upright,
	partial    = upright,
}
\IfFontExistsTF{XITSMath-Regular.otf}{
	\setmathfont[
	Extension    = .otf,
	BoldFont     = XITSMath-Bold,
	StylisticSet = 8,
	]{XITSMath-Regular}
	\setmathfont[range={cal,bfcal},StylisticSet=1]{XITSMath-Regular.otf}
}{
	\setmathfont[
	Extension    = .otf,
	BoldFont     = *bold,
	StylisticSet = 8,
	]{xits-math}
	\setmathfont[range={cal,bfcal},StylisticSet=1]{xits-math.otf}
}
% 在使用 Windows Vista 或之后版本的系统时，ctex 宏包会默认使用微软雅黑字体，
% 这可能会导致审查不合格。下面设置适合印刷的黑体，同时保持跨平台兼容性。
\ifthenelse{\equal{\xugu@fontset}{windows}}{
	\xeCJKsetup{EmboldenFactor=2}
	\IfFileExists{C:/bootfont.bin}{
		\setCJKmainfont[AutoFakeBold,AutoFakeSlant,ItalicFont=KaiTi_GB2312]{SimSun}
		\setCJKfamilyfont{zhkai}[AutoFakeBold]{KaiTi_GB2312}
	}{
		\setCJKmainfont[AutoFakeBold,AutoFakeSlant,ItalicFont=KaiTi]{SimSun}
		\setCJKfamilyfont{zhkai}[AutoFakeBold]{KaiTi}
	}
	\xeCJKsetup{SlantFactor = 0.5}
	\setCJKsansfont[AutoFakeBold]{SimHei}
	\setCJKfamilyfont{zhsong}[AutoFakeBold]{SimSun}
	\setCJKfamilyfont{zhhei}[AutoFakeBold]{SimHei}
}{}
% 类似地，ctex 2.4.14 开始在 macOS 下自动调用苹方黑体，所以必进行调整。
\ifthenelse{\equal{\xugu@fontset}{mac}}{
	\setCJKmainfont[
	UprightFont = * Light,
	BoldFont = * Bold,
	ItalicFont = Kaiti SC,
	BoldItalicFont = Kaiti SC Bold,
	]{Songti SC}
	\setCJKsansfont[BoldFont=* Medium]{Heiti SC}
	\setCJKfamilyfont{zhsong}[
	UprightFont = * Light,
	BoldFont = * Bold,
	]{Songti SC}
	\setCJKfamilyfont{zhhei}[BoldFont=* Medium]{Heiti SC}
	\setCJKfamilyfont{zhkai}[BoldFont=* Bold]{Kaiti SC}
	\xeCJKsetwidth{‘’“”}{1em}
}{}

%%%%%%%%%%%% 正文字体 %%%%%%%%%%%%%
% 重新定义\normalsize的格式: 默认普通字体12bp(小四)，1.5倍行距，首行缩进2字符
% 文档字体均为雅黑
\renewcommand\normalsize{%
	\@setfontsize\normalsize{12bp}{20bp}%
	\abovedisplayskip=12bp \@plus 2bp \@minus 2bp
	\abovedisplayshortskip=12bp \@plus 2bp \@minus 2bp
	\belowdisplayskip=\abovedisplayskip
	\belowdisplayshortskip=\abovedisplayshortskip
	\xiaosi[2.0]
	\heiti%ifxugu@type@internal\heiti\else\heiti\fi
}
% 添加首行不缩进，不生成编号和目录的小标
\newcommand{\describe}[1]{\par\noindent\textbf{#1}}
% 描述环境换行
\setdescription{labelsep=\textwidth}
% 根据习惯定义字号。用法：\xugu@def@fontsize{⟨字号名称⟩}{⟨磅数⟩}
% 避免了字号选择和行距的紧耦合。所有字号定义时为单倍行距，并提供选项指定行距倍数。
% 定义字体集
\def\xugu@def@fontsize#1#2{%
	\expandafter\newcommand\csname #1\endcsname[1][1.3]{%
		\fontsize{#2}{##1\dimexpr #2}\selectfont}}
% 一组字号定义。TODO：用 \zihao 替代，WORD 中的字号对应该关系（1bp = 72.27/72 pt）	
\xugu@def@fontsize{chuhao}{42bp}
\xugu@def@fontsize{xiaochu}{36bp}
\xugu@def@fontsize{yihao}{26bp}
\xugu@def@fontsize{xiaoyi}{24bp}
\xugu@def@fontsize{erhao}{22bp}
\xugu@def@fontsize{xiaoer}{18bp}
\xugu@def@fontsize{sanhao}{16bp}
\xugu@def@fontsize{xiaosan}{15bp}
\xugu@def@fontsize{sihao}{14bp}
\xugu@def@fontsize{banxiaosi}{13bp}
\xugu@def@fontsize{xiaosi}{12bp}
\xugu@def@fontsize{dawu}{11bp}
\xugu@def@fontsize{wuhao}{10bp}
\xugu@def@fontsize{xiaowu}{9bp}
\xugu@def@fontsize{liuhao}{7.5bp}
\xugu@def@fontsize{xiaoliu}{6.5bp}
\xugu@def@fontsize{qihao}{5.5bp}
\xugu@def@fontsize{bahao}{5bp}
%%%%%%%%%%%% 语言设置 %%%%%%%%%%%%%
% 由于 Unicode 的一些标点符号是中西文混用的：
% U+00B7（·）、U+2013（–）、U+2014（—）、U+2018（‘）、U+2019（’）、
% U+201C（“）、U+201D（”）、U+2025（‥）、U+2026（…）、U+2E3A（），
% 所以要根据语言设置正确的字体。 
\newcommand\xugu@setchinese{%
	\xeCJKResetPunctClass
}
\newcommand\xugu@setenglish{%
	\xeCJKDeclareCharClass{HalfLeft}{"2018, "201C}%
	\xeCJKDeclareCharClass{HalfRight}{
		"00B7, "2019, "201D, "2013, "2014, "2025, "2026, "2E3A,
	}%
}
\newcommand\xugu@setdefaultlanguage{%
	\ifxugu@language@chinese
	\xugu@setchinese
	\else
	\xugu@setenglish
	\fi
}
%%%%%%%%%%%% 段落 %%%%%%%%%%%%%

\AtBeginDocument{\setlength{\parindent}{0pt}}%设置在文档一开始就不缩进

\ctexset{%
	punct=plain,
	space=auto,
	autoindent=false}
% 利用 \pkg{enumitem} 命令调整默认列表环境间的距离，以符合中文习惯。
\setlist{nosep}
%%%%%%%%%%%% 章节标题 %%%%%%%%%%%%%
\usepackage{xcolor}
\newcommand\xugu@chapter@titleformat[1]{%
	\bfseries #1}
% 各级标题格式设置。
% 	章序号与章名之间空一个汉字符 微软雅黑三号字，居左书写，单倍行距，
%   一级节标题，节标题序号与标题名之间空一个汉字符（下同）。采用微软雅黑三号加粗字居左书写，
%   二级节标题， 采用雅黑四号居左书写，行距为固定值 20 磅，段前空 12 磅，段后空 6 磅。
%   三级节标题，采用黑体小四号12pt字居左书写，行距为固定值 20 磅，段前空 12 磅，段后空 6 磅。
%\RequirePackage{titlesec}
% 使用 titlesec 宏包设置各级标题样式；
% 取消chapter自带的自动换行
%\titleclass{\chapter}{straight}
%\titleformat{\chapter}[hang]{\raggedright\heiti\bfseries\erhao}{\chinese{chapter}.}{2em}{}
% 使用 \titlespacing 命令来控制标题之间的间距
%\titlespacing{\chapter}{0pt}{1ex plus 1ex minus .2ex}{1.3ex plus .2ex}
\ctexset{%
	chapter={
		afterindent=true, % 下一段首行缩进2字符、
		pagestyle={xugu@headings},
		beforeskip={0bp}, %段前
		aftername=\hskip\ccwd, % 标题标号后空一个字符间距
		afterskip={20bp}, %段后
		format={\raggedright\heiti\yihao\bfseries},
		nameformat={\raggedright\heiti\chuhao\bfseries},
		name=\relax,%正文标题号
		number={\ifxugu@language@chinese\arabic{chapter}\else\arabic{chapter}\fi}, %标题号
		numberformat=\relax,%目录的格式
		titleformat=\xugu@chapter@titleformat,
		lofskip=0pt,
		lotskip=0pt,
	},
	section={
		afterindent=true,
		beforeskip={20bp \@plus 1ex \@minus .2ex},
		afterskip={12bp \@plus .2ex},
		format={\raggedright\heiti\erhao[1.25]\bfseries}
	},
	subsection={
		afterindent=true,
		beforeskip={12bp \@plus 1ex \@minus .2ex},
		afterskip={6bp \@plus .2ex},
		format={\raggedright\heiti\sanhao[1.25]\bfseries},
	},
	subsubsection={
		afterindent=true,
		format={\raggedright\heiti\sihao[1.25]\bfseries},
	},
	paragraph={
		afterindent=false,
		format={\raggedright\heiti\xiaosi[1.25]\bfseries},
	},
	subparagraph={
		afterindent=false,
		format={\raggedright\heiti\xiaosi[1.25]},
	}
}
% tocline 是出现在目录中的条目，如果为空则此 chapter 不出现在目录中，如果省略表示目录出现 title；
% title 是章标题；header 是页眉出现的标题，如果忽略则取 title
\newcommand\xugu@pdfbookmark[2]{}
\newcommand\xugu@phantomsection{}
%%%%%%%%%%%% 目录样式 %%%%%%%%%%%%%
% 定义目录样式
% 调整目录样式，允许指定目录字体。对内仿宋，对外雅黑；
\setcounter{secnumdepth}{4}		%增加编号深度，从0开始，最多1.1.1.1.1
\setcounter{tocdepth}{2}		%增加目录深度
\RequirePackage{titletoc}

\renewcommand\tableofcontents{%
	\newgeometry{
		top     = 2.04cm,
		bottom  = 2.04cm,
		hmargin = 1.7cm,%1.7cm,
	}
	\pagestyle{xugu@headings}
	%\pagenumbering{Roman}%
	\null\vskip0.2cm
	\markboth{目录}{}
	\contentsname
	\heiti%\ifxugu@type@internal\heiti\else\heiti\fi % 目录字体雅黑；
	\xiaosi[2.0]\vspace{10pt}\@starttoc{toc}\normalsize
	}
\renewcommand{\contentsname}{
	%目录标题雅黑三号加粗居中
	\leftline{\heiti\xiaochu\ifxugu@language@chinese\bfseries{目录}
	\else\bfseries{CONTENTS}\fi}
} 
\def\@pnumwidth{2em}
\def\@tocrmarg{\@pnumwidth}
\def\@dotsep{1}
\renewcommand*\l@chapter[2]{%
	\ifnum \c@tocdepth >\m@ne
	\addpenalty{-\@highpenalty}%
	\vskip 4bp \@plus\p@ 
	\setlength\@tempdima{2.5em}%
	\begingroup
	\parindent \z@ \rightskip \@pnumwidth
	\parfillskip -\@pnumwidth
	\leavevmode
	\advance\leftskip\@tempdima
	\hskip -\leftskip
	\begingroup
	#1%
	\endgroup
	\leaders\hbox{$\m@th\mkern \@dotsep mu\hbox{.}\mkern \@dotsep mu$}\hfill%
	\nobreak #2\par
	\penalty\@highpenalty
	\endgroup
	\fi}
% 规定：目录中的章标题行居左书写，section缩进 2 个汉字符，二级节标题行缩进 4个汉字符
\patchcmd{\@dottedtocline}{\hb@xt@\@pnumwidth}{\hbox}{}{}
\renewcommand*\l@section{% 
	\@dottedtocline{1}{2.5\ccwd}{2.5em}} % 缩进1.5个字符，标号后2字符
\renewcommand*\l@subsection{%
	\@dottedtocline{2}{5\ccwd}{3em}}
%\renewcommand*\l@subsubsection{%
%	\@dottedtocline{3}{6\ccwd}{3em}}
%\renewcommand*\l@paragraph{%
%	\@dottedtocline{4}{9\ccwd}{3.75em}}
% 利用 notoccite 避免目录中引用编号混乱
\RequirePackage{notoccite}
%%%%%%%%%%%% 脚注 %%%%%%%%%%%%%
% 脚注符合中文习惯，数字带圈。生成带圈的脚注数字，最多处理到 10。
\ifthenelse{\equal{\xugu@fontset}{mac}}{
	\newfontfamily\xugu@circlefont{Songti SC Light}
}{
	\ifthenelse{\equal{\xugu@fontset}{windows}}{
		\newfontfamily\xugu@circlefont{SimSun}
	}{
		\IfFontExistsTF{XITS-Regular.otf}{
			\newfontfamily\xugu@circlefont{XITS-Regular.otf}
		}{
			\newfontfamily\xugu@circlefont{xits-regular.otf}
		}
	}
}
\def\xugu@textcircled#1{%
	\ifnum\value{#1} >9%
	\ClassError{xugudoctmp}%
	{Too many footnotes in this page.}{Keep footnote less than 10.}%
	\fi
	{\xugu@circlefont\symbol{\the\numexpr\value{#1}+"245F\relax}}%
}
\renewcommand{\thefootnote}{\xugu@textcircled{footnote}}
\renewcommand{\thempfootnote}{\xugu@textcircled{mpfootnote}}
% 定义脚注分割线，字号（宋体小五），以及悬挂缩进（1.5字符）。
\def\footnoterule{\vskip-3\p@\hrule\@width0.3\textwidth\@height0.4\p@\vskip2.6\p@}
\let\xugu@footnotesize\footnotesize
\renewcommand\footnotesize{\xugu@footnotesize\xiaowu[1.5]}
\footnotemargin1.0em\relax
% \@makefnmark 默认是上标样式，而在脚注部分要求为正文大小。
% 利用\patchcmd 动态调整 \@makefnmark 的定义。
\let\thu@makefnmark\@makefnmark
\def\thu@@makefnmark{\hbox{{\normalfont\@thefnmark}}}
\pretocmd{\@makefntext}{\let\@makefnmark\thu@@makefnmark}{}{}
\apptocmd{\@makefntext}{\let\@makefnmark\thu@makefnmark}{}{}
%% 数学相关
% 允许太长的公式断行、分页等。
\allowdisplaybreaks[4]
\renewcommand\theequation{\ifnum \c@chapter>\z@ \thechapter-\fi\@arabic\c@equation}
% 兼容旧的粗体命令：\pkg{bm} 的 \cs{bm} 和 \pkg{amsmath} 的 \cs{boldsymbol}。
\newcommand\bm{\symbf}
\renewcommand\boldsymbol{\symbf}
% 兼容{amssymb} 中的命令。
\newcommand\square{\mdlgwhtsquare}
% 允许在文本模式中使用 {checkmark}。
\AtBeginDocument{%
	\renewcommand\checkmark{\ensuremath{✓}}}
%%%%%%%%%%%% 浮动对象及表格 %%%%%%%%%%%%%
\usepackage{makecell}
% 设置浮动对象和文字之间的距离
\setlength{\floatsep}{6bp} %图形之间或图形与正文之间的距离
\setlength{\textfloatsep}{6bp} % 最后一个浮动对象顶端或第一个浮动对象底端与正文之间的距离
\setlength{\intextsep}{6bp} % 文中浮动顶端与底端所留的距离
\setlength{\@fpsep}{12bp \@plus2.0fil}
\setlength{\@fpbot}{0bp \@plus1.0fil}
\setlength{\@fptop}{6pt} %改变浮动体到页面顶部的距离
\setlength{\abovecaptionskip}{0pt}
\setlength{\belowcaptionskip}{0pt}
% 下面这组命令使浮动对象的缺省值稍微宽松一点，从而防止幅度对象占据过多的文本页面，
% 也可以防止在很大空白的浮动页上放置很小的图形。
\renewcommand{\textfraction}{0.15}
\renewcommand{\topfraction}{0.95}
\renewcommand{\bottomfraction}{0.65}
\renewcommand{\floatpagefraction}{0.60}
% 定制浮动图形和表格标题样式
% \begin{itemize}
%   \item 图表标题字体为 10pt， 这里写作xiao五号
%   \item 图序与图名文字之间空一个汉字符宽度。
%   \item 图：caption 在下，段前空 6 磅，段后空 12 磅
%   \item 表：caption 在上，段前空 12 磅，段后空 6 磅
% 图表标题设置成与标题相关
\renewcommand*{\thefigure}{\thechapter-\arabic{figure}}%正文标题会显示为x-x，而不是x.x
\renewcommand*{\thetable}{\thechapter-\arabic{table}}%正文标题会显示为x-x
\g@addto@macro\appendix{\renewcommand*{\thefigure}{\thechapter-\arabic{figure}}}%附录会显示为A-1类型的标题
\g@addto@macro\appendix{\renewcommand*{\thetable}{\thechapter-\arabic{table}}}%附录会显示为A-1类型的标题
% 图表标题设置成与标题不相关
%\renewcommand{\thefigure}{\arabic{figure}} % set caption label style to figrue1
%\renewcommand{\thetable}{\arabic{table}}
\renewcommand{\thesubfigure}{(\alph{subfigure})} % 子表子图的题注样例(a),(b)
\renewcommand{\thesubtable}{(\alph{subtable})}
\def\xugu@tabular{\wuhao[1.5]\old@tabular}
\DeclareCaptionFont{xugu}{\xiaosi}
\DeclareCaptionLabelSeparator{xugu}{\hspace{0.5em}}%\ccwd}}%表标题中：表x-x与后面表标题内容的间距
\DeclareCaptionFormat{myformat}{\textbf{#1#2}#3}%只加粗表x-x，不加粗后面的内容
\renewcommand\arraystretch{1.3} % 行距控制
% 表格题注默认为英文，将其设置成中文
\ifxugu@language@chinese%
%\renewcommand{\figurename}{图}
%\renewcommand{\tablename}{表}
	\ctexset{
		%chapter/name = {chinese},
		%contentsname = {目录},
		figurename = 图,
		tablename = 表,
	}
\fi
\captionsetup{
	font           = xugu,
	labelsep       = xugu,
	skip           = 0pt,
	figureposition = bottom,
	tableposition  = top,
	format=myformat
}
\captionsetup[sub]{font=xugu}
% 简单的表格使用三线表推荐用{hlinewd}。如果表格比较复杂还是用{booktabs} 的命令好一些。
\def\hlinewd#1{%
	\noalign{\ifnum0=`}\fi\hrule \@height #1 \futurelet
	\reserved@a\@xhline}
% 表格中支持跨行
\RequirePackage{multirow}
% 跨页表格
\RequirePackage{longtable}
\captionsetup[longtable]{
	justification=raggedright,
	singlelinecheck=false,
	skip = 0pt,
}
\setlength{\abovecaptionskip}{0pt} % 设置表标题上方的间距
\setlength{\belowcaptionskip}{0pt}

% 固定宽度的表格
\RequirePackage{tabularx}
% 表格中的反斜线
\RequirePackage{diagbox}
% 确定浮动对象的位置，可以使用 H，强制将浮动对象放到这里（可能效果很差）
\RequirePackage{float}
%%%%%%%%%%%% 图表索引 %%%%%%%%%%%%%
% 定义图表以及公式目录样式
\def\xugu@starttoc#1{% #1: float type, prepend type name in \listof*** entry.
	\let\oldnumberline\numberline
	\def\numberline##1{\oldnumberline{\csname #1name\endcsname\hskip.4em ##1}}
	\@starttoc{\csname ext@#1\endcsname}
	\let\numberline\oldnumberline}
\def\xugu@listof#1{% #1: float type
	\setcounter{tocdepth}{2} % restore tocdepth in case being modified
	\@ifstar
	{\xugu@chapter*[]{\csname list#1name\endcsname}\xugu@starttoc{#1}}
	{\xugu@chapter*{\csname list#1name\endcsname}\xugu@starttoc{#1}}}
\renewcommand\listoffigures{\xugu@listof{figure}}
\renewcommand*\l@figure{\@dottedtocline{1}{0em}{4em}}
\renewcommand\listoftables{\xugu@listof{table}}
\let\l@table\l@figure
%%%%%%%%%%%% 封面和封底 %%%%%%%%%%%%%
% 设置\xugusetup参数
\xugu@define@key{
	title = {
		default = {标题},
	},
	title* = {
		default = {Title},
		name = title@en,
	},
	date = {
		default = {\the\year-\two@digits{\month}-\two@digits{\day}},
	},
	version = {
		default = { },
	},
	header = {
		default = { },
	},
	header* = {
		default = { },
		name = header@en,
	},
	footer = {
		default = { },
	},
	footer* = {
		default = { },
		name = footer@en,
	},
	company = {
		default = { },
	},
	company* = {
		default = {CompanyName},
		name = company@en,
	},
	externaltitle = {
		default = {对外文档格式规范},
	},
	externaltitle* = {
		default = { },
		name = externaltitle@en,
	},
	web = {
		default = {WEB},
	},
	tel = {
		default = {Tel:},
	},
	notetitle = {
		default = {注意},
	},
	notetitle* = {
		default = {NOTE},
		name = notetitle@en,
	},
}
% 输出日期的给定格式：\cs{xugu@format@date}\marg{format}\marg{date}，
% 其中格式 \meta{format} 接受三个参数分别对应年、月、日，
% \meta{date} 是 ISO 格式的日期（yyyy-mm-dd）。
\newcommand\xugu@format@date[2]{%
	\edef\xugu@@date{#2}%
	\def\xugu@@process@date##1-##2-##3\@nil{%
		#1{##1}{##2}{##3}%
	}%
	\expandafter\xugu@@process@date\xugu@@date\@nil
}
%日期显示格式：中文或英文，显示年月日或年月（short）
\newcommand\xugu@date@zh@digit[3]{#1 / \number#2 / \number#3 /}
\newcommand\xugu@date@zh@digit@short[3]{#1 年 \number#2 月}
\newcommand\xugu@date@zh@short[3]{\zhdigits{#1}年\zhnumber{#2}月}
\newcommand\xugu@date@month[1]{%
	\ifcase\number#1\or
	January\or February\or March\or April\or May\or June\or
	July\or August\or September\or October\or November\or December%
	\fi
}
\newcommand\xugu@titlepage@date{%
	\begingroup
	\ifxugu@language@chinese
	\def\CJKglue{\hskip 1bp}%
	\sanhao\xugu@format@date{\xugu@date@zh@digit@short}{\xugu@date}\par
	\else%英文
	\sffamily\sanhao
	\xugu@format@date{\xugu@date@en@short}{\xugu@date}\par
	\fi
	\endgroup
}
\newcommand\xugu@date@en@short[3]{\xugu@date@month{#2}, #1}
%%% 生成封面总命令
\renewcommand\maketitle{%
	\clearpage
	\thispagestyle{empty}
	\ifxugu@type@internal\xugu@titlepage@internal
	\else\xugu@titlepage@external
	\fi
	\clearpage
}
\usepackage{eso-pic}
% maketitle对内文档样式:
\newcommand\xugu@titlepage@internal{
	\clearpage
	\thispagestyle{empty}
	\newgeometry{
		top     = 1.5cm,
		bottom  = 1.5cm,
		left= 1.7cm,%1.7cm,
		right= 1.7cm,%1.7cm,
	}
	\AddToShipoutPictureBG*{\raisebox{0cm}{\includegraphics[width=1.0\paperwidth,height=1.0\paperheight]{1}}}
	%\null%\vskip1.5cm
	\begingroup
	%\centering
	\raggedright
	\parbox[t][0.5cm][t]{\textwidth}{}
	\vskip0cm
	{\ifxugu@language@chinese\heiti\xiaochu[2.0]\xugu@title
	\else\heiti\xiaochu[2.0]\xugu@title@en\fi\par}
	\parbox[t][1cm][t]{\textwidth}{}
	\par
	{\heiti\xiaosi[2.0]\xugu@version}% 需要方括号把范围括起来
	\par
	%\vskip 0.8cm
	{\heiti\xiaosi[2.0]\xugu@date}
	\vfill %中间填满空白相当于\vspace{\fill}
	\begin{minipage}[b]{1\textwidth}
		\raggedright
		\ifxugu@object@xugudb\includegraphics[width=5cm]{虚谷数据库logo+中文+英文（透明底）}\fi
		\ifxugu@object@xugutsdb\includegraphics[width=5cm]{虚谷数据库logo+中文+英文（透明底）}\fi
		\ifxugu@object@yourongdb\includegraphics[width=7cm]{youronglogo}\fi
		\ifxugu@object@shentongdb\includegraphics[width=7cm]{shentonglogo}\fi
	\end{minipage}
	\iffalse
	\begin{minipage}[b]{1\textwidth}
		\raggedright\heiti\xiaosi[2.0]\textbf{\xugu@company}
	\end{minipage}
	\fi
	%\noindent\hfill %两个minipage放在一排（logo和公司名称分别左右对齐）
	\vskip 0.5cm
	%\null
	%\parbox[c][1.28cm][c]{0.45\textwidth}{\raggedleft\xugu@titlepage@declare}\par
	%
	\endgroup
	%恢复到原来的页边距
	\restoregeometry
	\clearpage
}

\newcommand\xugu@titlepage@declare{
	\heiti\sanhao[2.0]%
	\ifxugu@language@chinese
	版权所有\par
	\else%英文页面
	All rights reserved\par
	\fi
}
% maketitle对外文档样式:
\newcommand\xugu@titlepage@external{
	\newgeometry{
		top     = 0cm,
		bottom  = 0cm,
		hmargin = 0cm,
	}
	\begingroup
	\begin{minipage}[t]{1.0\textwidth} %minipage，对齐方式c（中线）t（顶线）b当前基线{}内为宽度
		\vspace{-\baselineskip} 		% 水平对齐
		\includegraphics[height=7cm]{externalp1}
		\begin{minipage}[t]{0.8\textwidth} 
			\ifxugu@object@xugudb\includegraphics[height=3.9cm]{xugulogo}\fi
			\ifxugu@object@yourongdb\includegraphics[height=7cm]{youronglogo}\fi
			\ifxugu@object@shentongdb\includegraphics[height=2.5cm]{shentonglogo}\fi
		\end{minipage}
		\par
	\end{minipage}
	\begin{minipage}[t]{19cm} 
		\vskip 1.2cm
		\ifxugu@language@chinese\heiti\xiaochu[2.0]\xugu@externaltitle
		\else\heiti\yihao[2.0]\xugu@externaltitle@en\fi
		\par
	\end{minipage}
	\centering
	\vskip 1cm % 行间距空出1cm
	\begin{figure}[htbp]
		\centering
		\ifxugu@object@xugudb\includegraphics[width=20.9cm]{xugutitle}\fi
		\ifxugu@object@shentongdb\includegraphics[width=20.9cm]{shentonglogo1}\fi
	\end{figure}
	\vfill %中间填满空白相当于\vspace{\fill}
	\begin{minipage}[t]{20.5cm} 
		\vspace{-\baselineskip}% 水平对齐，一行文本对齐\leftline{左对齐} \centerline{居中} \rightline{右对齐}
		\begin{flushright}
			\heiti\xiaosan\xugu@web
			\hspace{0.2cm}
			\includegraphics[height=1.5cm]{externalp2}
		\end{flushright}
	\end{minipage}
	\vskip 1cm
	\endgroup
	\restoregeometry
}
%封底
\newcommand\makeend{
	\clearpage
	\thispagestyle{empty}
	\newgeometry{
		top     = 1.5cm,
		bottom  = 1.5cm,
		left= 1.7cm,%1.7cm,
		right= 1.7cm,%1.7cm,
	}
	\AddToShipoutPictureBG*{\raisebox{0cm}{\includegraphics[width=1.0\paperwidth,height=1.0\paperheight]{2}}}
	%\null%\vskip1.5cm
	\begingroup
	%\centering
	\raggedright
	\parbox[t][1cm][t]{\textwidth}{}
	\vfill %中间填满空白相当于\vspace{\fill}
	\begin{figure}[htbp]
		\begin{minipage}[h]{0.5\textwidth}
			\centering
			%\raggedright
			\includegraphics[width=3cm]{weixin}
		\end{minipage}
		\noindent\hfill
		\begin{minipage}[h]{0.5\textwidth}
			\raggedright
			\heiti\xiaosi[2.0]\textbf{\xugu@company}
			\vskip0.2cm
			\heiti\xiaosi[2.0]\textbf{联系电话：400-8886236}
			\vskip0.2cm
			\heiti\xiaosi[2.0]\textbf{官方网站：\href{https://www.xugudb.com}{\textcolor{black}{www.xugudb.com}}}
		\end{minipage}
	\end{figure}
	%\vskip 0.3cm
	%\null
	%\parbox[c][1.28cm][c]{0.45\textwidth}{\raggedleft\xugu@titlepage@declare}\par
	%
	\endgroup
	%恢复到原来的页边距
	\restoregeometry
}
%旧的封底
\newcommand\maketitleend{	
	\clearpage
	\thispagestyle{empty}
	\newgeometry{
		top     = 0cm,
		bottom  = 0cm,
		hmargin = 0cm,
	}
	\begingroup
	\begin{minipage}[t]{1.0\textwidth}
		\vspace{-\baselineskip} 	
		\includegraphics[height=7cm]{externalp1}
		\begin{minipage}[t]{0.8\textwidth} 
			\ifxugu@object@xugudb\includegraphics[height=3.9cm]{xugulogo}\fi
			\ifxugu@object@yourongdb\includegraphics[height=7cm]{youronglogo}\fi
			\ifxugu@object@shentongdb\includegraphics[height=2.5cm]{shentonglogo}\fi
		\end{minipage}
		\par
	\end{minipage}
	\begin{minipage}[t]{19cm} 
		\vskip 1.7cm
		{  }
	%	\heiti\xiaochu\xugu@externaltitle
	\end{minipage}
	\centering
	\vskip 1cm
	\begin{figure}[htbp]
		\centering
		\ifxugu@object@xugudb\includegraphics[width=20.9cm]{xugutitleend}\fi
		\ifxugu@object@shentongdb\includegraphics[width=20.9cm]{shentonglogo2}\fi
	\end{figure}
	\vfill %中间填满空白相当于\vspace{\fill}
	\begin{minipage}[t]{20.5cm} 
		\vspace{-\baselineskip}
		\begin{flushright}
			\heiti\xiaosan\xugu@tel
			\hspace{0.2cm}
			\includegraphics[height=1.5cm]{externalp2}
		\end{flushright}
	\end{minipage}
	\vskip 1cm
	\endgroup
	\restoregeometry
}

%版权页
\renewcommand\copyright{%
	\thispagestyle{empty} % 隐藏版权页的页眉页脚
	\parbox[t][0.5cm][t]{\textwidth}{}
	\vspace{\baselineskip}
	\describe{版权所有 © 2026 成都虚谷伟业科技有限公司。}\\
	\describe{声明}\\
	未经本公司正式书面许可，任何企业和个人不得擅自摘抄、复制、使用本文档中的部分或全部内容，且不得以任何形式进行传播。否则，本公司将保留追究其法律责任的权利。\\
	用户承诺在使用本文档时遵守所有适用的法律法规，并保证不以任何方式从事非法活动。不得利用本文档内容进行任何侵犯他人权益的行为。
	\vspace{\baselineskip}
	\describe{商标声明}
	\vskip 0.1cm
	\raggedright % 将图片左对齐排列
	\includegraphics[width=0.15\textwidth]{虚谷数据库logo+中文+英文（透明底）}\par
	\vspace{-0.3cm}
	为成都虚谷伟业科技有限公司的注册商标。\\
	本文档提及的其他商标或注册商标均非本公司所有。
	\vspace{\baselineskip}
	\describe{注意事项}\\
	您购买的产品或服务应受本公司商业合同和条款的约束，本文档中描述的部分产品或服务可能不在您的购买或使用范围之内。由于产品版本升级或其他原因，本文档内容将不定期进行更新。\\
	除非合同另有约定，本文档仅作为使用指导，所有内容均不构成任何声明或保证。
	\vspace{2cm}
	\begin{flushleft}
		\large\textbf{成都虚谷伟业科技有限公司}
	\end{flushleft}
	地址：四川省成都市锦江区锦盛路138号佳霖科创大厦5楼3-14号\\
	邮编：610023\\
	网址：\href{https://www.xugudb.com}{\textcolor{black}{www.xugudb.com}}\\
	\clearpage % 清除页面
}

%%%%%%%%%%%% 代码环境 %%%%%%%%%%%%%
% 代码环境：五号宋体，1倍行距。

% 
\RequirePackage{listings}
\lst@CCPut \lst@ProcessOther
    {"21}{"22}{"23}{"25}{"26}{"27}{"28}{"29}
	{"2A}{"2B}{"2C}{"2E}{"2F}
    {"3A}
\z@

% \lst@CCPut 处理那些可以直接输出的符号，例如字母表中的字母和数字
% \lst@CCPutMacro 处理那些无法直接输出，或想要通过宏来调整输出方式的符号，例如 # 需要通过宏 \# 来输出
\lst@CCPutMacro
%	\lst@ProcessOther {"23}\#
%	\lst@ProcessLetter{"24}\textdollar
%	\lst@ProcessOther {"25}\%
%	\lst@ProcessOther {"26}\&
	\lst@ProcessOther {"3B}{$;$}
	\lst@ProcessOther {"2D}{-{}}
	\lst@ProcessOther {"20}\ 
	\@empty\z@\@empty

\lstset{%
	breaklines=true,% 仅在空白处自动换行
	columns=fixed,       
	tabsize=4,% tab分隔符大小
	%numbers=left,% 在左侧显示行号
	numberstyle=\tiny\color{gray},% 设定行号格式，大小颜色等
	basicstyle=\wuhao\ttfamily,% 将代码字体设为宋体
	frame=single,% 不显示边框none,显示single
	% 设定背景颜色灰色\color[RGB]{224,224,224}
	backgroundcolor=\color[RGB]{238,238,238},
%	keywordstyle=\color[RGB]{40,40,255},% 设定关键字颜色 
	commentstyle=\color[RGB]{136,136,136}\ttfamily,% 注释风格
%	stringstyle=\color{red}\ttfamily,% 字符串风格
	morestring=[b]',% 定义字符串
	morestring=[b]",% 定义字符串
	morecomment=[l]{--},% 定义单行注释
	morecomment=[l]{//},% 定义单行注释
	morecomment=[s]{/*}{*/},% 定义多行注释
	extendedchars=false,% 解决代码跨页时，章节标题，页眉等汉字不显示的问题 
	escapeinside={@!}{!@}
}

\lstdefinelanguage{xgsql}{
	language = SQL,
	morekeywords={
		ABORT,ABOVE,ABSOLUTE,ACCESS,ACCOUNT,ACTION,ADD,AFTER,AGGREGATE,ALL,ALLROWS,ALTER,ANALYZE,AND,ANY,AOVERLAPS,APPEND,ARCHIVELOG,ARE,ARRAY,AS,ASC,ASSIGN,AT,AUDIT,AUDITOR,AUTHID,AUTHORIZATION,AUTO,
		BACKUP,BACKWARD,BADFILE,BCONTAINS,BEFORE,BEGIN,BETWEEN,BINARY,BINTERSECTS,BIT,BITCONST,BLOCK,BLOCKS,BODY,BOTH,BOUND,BOVERLAPS,BREAK,BUFFERPOOL,BUILD,BULK,BWITHIN,BY,
		CACHE,CALL,CASCADE,CASE,CAST,CATCH,CATEGORY,CHAIN,CHARACTER,CHARACTERISTICS,CHECK,CHECKPOINT,CHOOSE,CHUNK,CLOSE,CLUSTER,COALESCE,COLLATE,COLLECT,COLUMN,COLUMNS,COMMENT,COMMIT,COMMITTED,COMPLETE,COMPRESS,COMPUTE,CONNECT,CONNECTNODES,CONSTANT,CONSTRAINT,CONSTRAINTS,CONSTRUCTOR,CONTAINS,CONTINUE,CONTXT,COPY,CORRESPONDING,CPUPERCALL,CPUPERSESSION,CREATE,CREATEDB,CREATEUSER,CROSS,CROSSES,CUBE,CURRENT,CURSOR,CURSORQUOTA,CYCLE,
		DATABASE,DATAFILE,DATE,DATETIME,DAY,DBA,DEALLOCATE,DEC,DECIMAL,DECLARE,DECODE,DECRYPT,DEFAULT,DEFERRABLE,DEFERRED,DELETE,DELIMITED,DELIMITERS,DEMAND,DESC,DESCRIBE,DETERMINISTIC,DIR,DISABLE,DISASSEMBLE,DISCORDFILE,DISJOINT,DISTINCT,DO,DOMAIN,DOUBLE,DRIVEN,DROP,
		EACH,ELEMENT,ELSE,ELSIF,ENABLE,ENCODING,ENCRYPT,ENCRYPTOR,END,ENDCASE,ENDFOR,ENDIF,ENDLOOP,EQUALS,ESCAPE,EVERY,EXCEPT,EXCEPTION,EXCEPTIONS,EXCLUSIVE,EXECUTE,EXIST,EXISTS,EXIT,EXPIRE,EXPLAIN,EXPORT,EXTEND,EXTERNAL,EXTRACT,
		FAILEDLOGINATTEMPTS,FALSE,FAST,FCONST,FETCH,FIELD,FIELDS,FILTER,FINAL,FINALLY,FIRST,FIRSTROWS,FLASHBACK,FLOAT,FOLLOWING,FOR,FORALL,FORCE,FOREIGN,FORWARD,FOUND,FREELIST,FREELISTS,FROM,FULL,FUNCTION,
		GENERATED,GET,GLOBAL,GOTO,GRANT,GREATEST,GROUP,GROUPING,GROUPS,
		HANDLER,HASH,HAVING,HEAP,HIDE,HINT,HINTTEXT,HOTSPOT,HOUR,
		ICONST,IDENTIFIED,IDENTIFIER,IDENTITY,IF,ILIKE,IMMEDIATE,IMPORT,IN,INCLUDE,INCREMENT,INDEX,INDEXASC,INDEXDESC,INDEXFSS,INDEXJOIN,INDEXTYPE,INDICATOR,INDICES,INHERITS,INIT,INITIAL,INITIALLY,INITRANS,INNER,INOUT,INSENSITIVE,INSERT,INSTANTIABLE,INSTEAD,INTERSECT,INTERSECTS,INTERVAL,INTO,IO,IS,ISNULL,ISOLATION,ISOPEN,IDENT,IGNORE,
		JOB,JOIN,
		KEEP,KEY,KEYSET,
		LABEL,LANGUAGE,LAST,LEADING,LEAST,LEAVE,LEFT,LEFTOF,LENGTH,LESS,LEVEL,LEVELS,LEXER,LIBRARY,LIKE,LIMIT,LINK,LIST,LISTEN,LOAD,LOB,LOCAL,LOCATION,LOCATOR,LOCK,LOGFILE,LOGGING,LOGIN,LOGOFF,LOGON,LOGOUT,LOOP,LOVERLAPS,
		MATCH,MATCHED,MATERIALIZED,MAX,MAXCONNECTTIME,MAXEXTENTS,MAXIDLETIME,MAXSIZE,MAXSTORENUM,MAXTRANS,MAXVALUE,MAXVALUES,MEMBER,MEMORY,MERGE,MINEXTENTS,MINUS,MINUTE,MINVALUE,MISSING,MODE,MODIFY,MONTH,MOVEMENT,
		NAME,NAMES,NATIONAL,NATURAL,NCHAR,NESTED,NEW,NEWLINE,NEXT,NO,NOAPPEND,NOARCHIVELOG,NOAUDIT,NOCACHE,NOCOMPRESS,NOCREATEDB,NOCREATEUSER,NOCYCLE,NODE,NOFORCE,NOFOUND,NOINDEX,NOLOGGING,NONE,NOORDER,NOPARALLEL,NOT,NOTFOUND,NOTHING,NOTIFY,NOTNULL,NOVALIDATE,NOWAIT,NULL,NULLIF,NULLS,NUMBER,NUMERIC,NVARCHAR,NVARCHAR2,NVL,NVL2,
		OBJECT,OF,OFF,OFFLINE,OFFSET,OIDINDEX,OIDS,OJOIN,OLD,ON,ONLINE,ONLY,OPEN,OPERATOR,OPTION,OR,ORDER,ORDERD,ORGANIZATION,OTHERVALUES,OUT,OUTER,OVER,OVERLAPS,OWNER,
		PACKAGE,PARALLEL,PARAMETERS,PARTIAL,PARTITION,PARTITIONS,PASSWORD,PASSWORDLIFEPERIOD,PASSWORDLOCKTIME,PCTFREE,PCTINCREASE,PCTUSED,PCTVERSION,PERIOD,POLICY,PRAGMA,PREBUILT,PRECEDING,PRECISION,PREPARE,PRESERVE,PRIMARY,PRIOR,PRIORITY,PRIVATESGA,PRIVILEGES,PROCEDURAL,PROCEDURE,PROFILE,PROTECTED,PUBLIC,
		QUERY,QUOTA,
		RAISE,RANGE,RAW,READ,READS,READSPERCALL,READSPERSESSION,REBUILD,RECOMPILE,RECORD,RECORDS,RECYCLE,REDUCED,REF,REFERENCES,REFERENCING,REFRESH,REINDEX,RELATIVE,RENAME,REPEATABLE,REPLACE,REPLICATION,RESOURCE,RESTART,RESTORE,RESTRICT,RESULT,RESULTCACHE,RETURN,RETURNING,REVERSE,REVOKE,REWRITE,RIGHT,RIGHTOF,ROLE,ROLLBACK,ROLLUP,ROVERLAPS,ROW,ROWCOUNT,ROWID,ROWS,ROWTYPE,RULE,RUN,RETURNS,
		SAVEPOINT,SCHEMA,SCONST,SCROLL,SECOND,SEGMENT,SELECT,SELF,SEQUENCE,SERIALIZABLE,SESSION,SESSIONPERUSER,SET,SETOF,SETS,SHARE,SHOW,SHUTDOWN,SIBLINGS,SIZE,SLOW,SNAPSHOT,SOME,SPATIAL,SPLIT,SSO,STANDBY,START,STATEMENT,STATIC,STATISTICS,STEP,STOP,STORAGE,STORE,STORENODES,STREAM,SUBPARTITION,SUBPARTITIONS,SUBTYPE,SUCCESSFUL,SYNONYM,SYSTEM,SESSIONUSER,
		TABLE,TABLESPACE,TEMP,TEMPLATE,TEMPORARY,TEMPSPACEQUOTA,TERMINATED,THAN,THEN,THROW,TIME,TIMESTAMP,TO,TOP,TOTALRESOURCELIMIT,TOUCHES,TRACE,TRAILING,TRAN,TRANSACTION,TRIGGER,TRIM,TRUE,TRUNCATE,TRUSTED,TRY,TYPE,
		UNBOUNDED,UNDER,UNDO,UNIFORM,UNION,UNIONJOIN,UNIQUE,UNLIMITED,UNLISTEN,UNLOCK,UNPROTECTED,UNTIL,UOVERLAPS,UPDATE,USE,USEHASH,USER,USING,
		VACUUM,VALID,VALIDATE,VALUE,VALUES,VARCHAR,VARCHAR2,VARRAY,VARYING,VERBOSE,VERSION,VIEW,VOCABLE,
		WAIT,WHEN,WHENEVER,WHERE,WHILE,WITH,WITHIN,WITHOUT,WORK,WRITE,
		XML,YEAR,ZONE
	},
%	keywordstyle=\color[RGB]{0,0,139},% 关键字风格
	keywordstyle=\color{blue},% 关键字风格
	numberstyle=\color{blue};
	identifierstyle=\color[RGB]{0,0,0},% 标识符风格
	sensitive=true,% 大小写敏感。
	morecomment=[l]{//},% 定义单行注释
	morecomment=[s]{/*}{*/},% 定义多行注释
	stringstyle=\color[RGB]{139,0,0}\ttfamily,% 字符串风格
	morestring=[b]',% 定义字符串
	morestring=[b]"% 定义字符串
  }

%\RequirePackage{listings}
%\lstset{%
%	breaklines=true,% 仅在空白处自动换行
%	columns=fixed,       
%	tabsize=4,% tab分隔符大小
%	%numbers=left,% 在左侧显示行号
%	numberstyle=\tiny\color{gray},% 设定行号格式，大小颜色等
%	basicstyle=\wuhao\ttfamily,% 将代码字体设为宋体
%	frame=single,% 不显示边框none,显示single
%	% 设定背景颜色灰色\color[RGB]{224,224,224}
%	backgroundcolor=\color[RGB]{238,238,238},
%	keywordstyle=\color[RGB]{40,40,255},% 设定关键字颜色 
%	% 设置代码注释的格式灰色(三个值相等，值越小灰越深)  
%	commentstyle=\it\color[RGB]{136,136,136},
%	stringstyle=\rmfamily\slshape\color[RGB]{128,0,0},% 设置字符串格式
%	showstringspaces=false,% 不显示字符串中的空格
%	% 解决代码跨页时，章节标题，页眉等汉字不显示的问题 
%	extendedchars=false,
%	escapeinside={@!}{!@}
%}
%%%%%%%%%%%% 注意环境 %%%%%%%%%%%%%


\newenvironment{xgnote}[1]{
	\begin{tcolorbox}[
		beamer,
		arc=5mm,
		title=\ifxugu@language@chinese\heiti\xugu@notetitle
		\else\xugu@notetitle@en\fi] 
		#1
	\end{tcolorbox}
}

\usepackage{lipsum}
\usepackage{graphicx}
\usepackage[most]{tcolorbox}

% 重定义quote环境
\definecolor{mygray}{gray}{0.95}
\renewenvironment{quote}
{\begin{tcolorbox}[colback=mygray, boxrule=0pt, sharp corners, left=10pt, right=10pt, top=10pt, bottom=10pt]}
{\end{tcolorbox}}

\newenvironment{newquote}
{\par\noindent\hrulefill\begin{quote}}
{\end{quote}\noindent\hrulefill}

%----------------------------------------------------------------------------------------
%	  参考文献（待）
%----------------------------------------------------------------------------------------
%----------------------------------------------------------------------------------------
%	  其他宏包设置
%----------------------------------------------------------------------------------------
\newcommand\xugu@atendpackage{\csname ctex_at_end_package:nn\endcsname}
%%% \subsubsection{\pkg{hyperref} 宏包}
\xugu@atendpackage{hyperref}{
	\hypersetup{
		linktoc            = all,
		bookmarksdepth     = 2,
		bookmarksnumbered  = true,
		bookmarksopen      = true,
		bookmarksopenlevel = 1,
		unicode            = true,
		psdextra           = true,
		breaklinks         = true,
		plainpages         = false,
		pdfdisplaydoctitle = true,
		pdfnewwindow=true,
		hidelinks,
		colorlinks=true,%设置链接文本蓝色
		linkcolor=blue,%设置链接文本蓝色
		filecolor=blue,%设置链接文本蓝色
		urlcolor=blue,%设置链接文本蓝色
	}%
	\newcounter{xugu@bookmark}
	\renewcommand\xugu@pdfbookmark[2]{%
		\phantomsection
		\stepcounter{xugu@bookmark}%
		\pdfbookmark[#1]{#2}{xuguchapter.\thexugu@bookmark}%
	}
	\renewcommand\xugu@phantomsection{%
		\phantomsection
	}
	\pdfstringdefDisableCommands{
		\let\\\@empty
		\let\hspace\@gobble
	}%
	% \pkg{hyperref} 与 \pkg{unicode-math} 存在一些兼容性问题
	\@ifpackagelater{hyperref}{2019/04/27}{}{%
		\g@addto@macro\psdmapshortnames{\let\mu\textmu}
	}%
}
%%% \subsubsection{\pkg{longtable} 宏包}
% 采用 longtable 来处理跨页的表格。同样我们需要设置其默认字体为五号。
\AtBeginDocument{%
	\let\xugu@LT@array\LT@array
	\def\LT@array{\xiaosi[2.0]\xugu@LT@array} % set default font size
}
% 定理类环境宏包
\RequirePackage[amsmath,thmmarks,hyperref]{ntheorem}
% 给自定义的宏后面自动加空白
% \usepackage{xspace}

% 借用 ltxdoc 里面的几个命令。
\def\cmd#1{\cs{\expandafter\cmd@to@cs\string#1}}
\def\cmd@to@cs#1#2{\char\number`#2\relax}
\DeclareRobustCommand\cs[1]{\texttt{\char`\\#1}}

\newcommand*{\meta}[1]{{%
		\ensuremath{\langle}\rmfamily\itshape#1\/\ensuremath{\rangle}}}
\providecommand\marg[1]{%
	{\ttfamily\char`\{}\meta{#1}{\ttfamily\char`\}}}
\providecommand\oarg[1]{%
	{\ttfamily[}\meta{#1}{\ttfamily]}}
\providecommand\parg[1]{%
	{\ttfamily(}\meta{#1}{\ttfamily)}}
\providecommand\pkg[1]{{\sffamily#1}}

% hyperref 宏包在最后调用
\RequirePackage{hyperref}
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% 在模板文档结束时即装入配置文件，这样用户就能在导言区进行相应的修改
\AtEndOfClass{\sloppy}
\ifxugu@object@xugudb\input{OEM/XuGuVariable.tex}
\else\input{OEM/ReplacementName.tex}\fi
\endinput
%% End of file `xugudoctmp.cls'.
