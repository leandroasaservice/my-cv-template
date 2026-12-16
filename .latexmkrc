# Run `latexmk` from the repo root to build build/main.pdf.
# Run `CV_LAYOUT=ats latexmk` to build build/main-ats.pdf. The layouts are in layouts/.
$pdf_mode = 1;
$out_dir = 'build';
@default_files = ('main.tex');

my $layout = $ENV{'CV_LAYOUT'} || 'pastel';
die "There is no layout '$layout': layouts/$layout.tex does not exist.\n"
    unless $layout =~ /^[a-z]+$/ && -f "layouts/$layout.tex";
$jobname = "main-$layout" unless $layout eq 'pastel';
$pre_tex_code = "\\def\\cvlayout{$layout}";

# %P is %S (the .tex file) with $pre_tex_code in front.
$pdflatex = 'pdflatex -interaction=nonstopmode -file-line-error -synctex=1 %O %P';

# Find the classes and packages in style/.
ensure_path('TEXINPUTS', './style//');
