# Run `latexmk` from the repo root to build build/main.pdf.
# Run `CV_LAYOUT=ats latexmk` to build build/main-ats.pdf. The layouts are in layouts/.
# Run `CV_LANG=pt-BR latexmk` to build build/main-pt-BR.pdf. The languages are in content/.
$pdf_mode = 1;
$out_dir = 'build';
@default_files = ('main.tex');

my $layout = $ENV{'CV_LAYOUT'} || 'pastel';
die "There is no layout '$layout': layouts/$layout.tex does not exist.\n"
    unless $layout =~ /^[a-z]+$/ && -f "layouts/$layout.tex";

# Without CV_LANG, build English, or the language that is left if you deleted English.
my @langs = map { s{^content/}{}r } grep { -d } glob('content/*');
my ($default) = ((grep { $_ eq 'en-US' } @langs), @langs);
my $lang = $ENV{'CV_LANG'} || $default;
die "There is no language '$lang': the folder content/$lang does not exist.\n"
    unless grep { $_ eq $lang } @langs;

# `task check` in Taskfile.yml uses the same names.
$jobname = 'main';
$jobname .= "-$layout" unless $layout eq 'pastel';
$jobname .= "-$lang" unless $lang eq 'en-US';
$pre_tex_code = "\\def\\cvlayout{$layout}\\def\\cvlang{$lang}";

# %P is %S (the .tex file) with $pre_tex_code in front.
$pdflatex = 'pdflatex -interaction=nonstopmode -file-line-error -synctex=1 %O %P';

# Find the classes and packages in style/.
ensure_path('TEXINPUTS', './style//');
