<!-- Keep in sync with README.pt-BR.md. -->
[![English](https://img.shields.io/badge/lang-English-blue)](README.md)
[![Português](https://img.shields.io/badge/lang-Portugu%C3%AAs-lightgrey)](README.pt-BR.md)

# CV template

A one-page CV in LaTeX, in English and Brazilian Portuguese. Each language builds two PDFs with
the same content:

| Layout | For | English (`en-US`, default) | Portuguese (`pt-BR`) |
| --- | --- | --- | --- |
| `pastel` (default) | People: two columns, with colours | `build/main.pdf` | `build/main-pt-BR.pdf` |
| `ats` | Applicant tracking systems: one plain column | `build/main-ats.pdf` | `build/main-ats-pt-BR.pdf` |

See an example of each: [pastel](https://github.com/leandroasaservice/my-cv-template/releases/latest/download/cv_jane_doe.pdf) and
[ats](https://github.com/leandroasaservice/my-cv-template/releases/latest/download/cv_jane_doe-ats.pdf).

All the data in this repo is invented: the person, the employers, the certificates and the links.

## Start

**Make your copy private.** A CV has your phone number and email, and in a public repo everyone
can read them, also in old commits.

1. Select **Use this template** > **Create a new repository**, and choose **Private**. Don't fork
   it: a fork of a public repo is always public.
2. Clone your copy and install the tools. On macOS:

   ```sh
   brew install go-task ltex-ls-plus
   brew install --cask mactex-no-gui   # TeX Live
   task setup                          # turn on the pre-commit hook
   ```

3. Choose your languages. `content/` has one folder for each: `en-US` and `pt-BR`. If you need
   only one, delete the other folder, `README.pt-BR.md` or this file, and the badges at the top of
   the README that you keep. The commands then build your language by default.
4. Replace the mock data in `content/<language>/`, starting with `contact.tex`. The comments at
   the top of each file explain what to write.
5. In `.vscode/settings.json`, replace the mock words in the spelling dictionary, such as `Globex`
   and `Initech`, with the words that your CV needs. Each language has its own list.
6. To publish the PDFs from GitHub, see [Release](#release).

## Use

```sh
task build                            # lint, spell-check and build the pastel layout
task build LAYOUT=ats                 # same, for the ats layout
task build CV_LANG=pt-BR              # same, in Portuguese
task build LAYOUT=ats CV_LANG=pt-BR   # both options together
task check                            # lint, build every PDF, confirm each is one page
task spell                            # check spelling and grammar
task clean                            # delete build/
```

In VS Code, install the recommended extensions to build and check as you edit. They build only
the pastel layout in the default language. For the other PDFs, use the commands above.

## Edit

- `content/`: the text, in one folder per language. The languages share nothing, so when you
  change a date, a link or a job, change it in each language. Each file starts with a guide: what
  to write there, what to leave out, and how. Most files are shared by both layouts, but skills,
  languages and projects are separate: update `ats-skills.tex` and `ats-additional.tex` too.
- `layouts/`: which sections each layout has, and their order.
- `style/`: how each layout looks. To change the colour of the pastel layout, edit
  `\ExecuteOptions{blue}` in `pastelcv.cls`.
- `.vscode/settings.json`: the spelling dictionary. Add unknown words here.

## Release

GitHub Actions can publish the PDFs as a GitHub release. This is **only for private repos**, so
it is commented out here. To turn it on in your private copy, uncomment the blocks between the
`PRIVATE REPO ONLY` lines, removing only the first `# ` of each line:

1. In `.github/workflows/check.yml`, the step `Save the PDFs`.
2. In `.github/workflows/release.yml`, the job `publish`. Replace `jane_doe` with your name there:
   it is part of the PDF file names.

Then commit everything and run:

```sh
task release VERSION=v2027.01 MSG="What changed"
task release VERSION=v2027.01-acme MSG="Sent to Acme 2027-01-15"
```

This runs the checks and pushes a tag. GitHub Actions then publishes the PDFs, with `MSG` as the
notes. If you did not turn publishing on, it only runs the checks again.

## License

This template is under the [MIT License](LICENSE), except `style/pastelcv.cls` and
`style/pastelcv.sty`. They are based on
[Pastel CV](https://www.overleaf.com/latex/templates/pastel-cv/ygmdxppqvdyx) by Sarah Lang
(LaTeX Ninja), and are under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). They were
changed: the fonts and page setup were moved into the class, and commands were added to share the
text with the ats layout and to print small capitals with accents. If you publish a copy of them, keep this credit.
