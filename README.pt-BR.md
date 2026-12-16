<!-- Keep in sync with README.md. -->
[![English](https://img.shields.io/badge/lang-English-lightgrey)](README.md)
[![Português](https://img.shields.io/badge/lang-Portugu%C3%AAs-blue)](README.pt-BR.md)

# Modelo de currículo

Um currículo de uma página em LaTeX, em português do Brasil e em inglês. Cada idioma gera dois
PDFs com o mesmo conteúdo:

| Layout | Para quem | Português (`pt-BR`) | Inglês (`en-US`, padrão) |
| --- | --- | --- | --- |
| `pastel` (padrão) | Pessoas: duas colunas, com cores | `build/main-pt-BR.pdf` | `build/main.pdf` |
| `ats` | Sistemas de triagem de currículos (ATS): uma coluna simples | `build/main-ats-pt-BR.pdf` | `build/main-ats.pdf` |

Veja um exemplo de cada: [pastel](https://github.com/leandroasaservice/my-cv-template/releases/latest/download/cv_jane_doe-pt-BR.pdf) e
[ats](https://github.com/leandroasaservice/my-cv-template/releases/latest/download/cv_jane_doe-ats-pt-BR.pdf).

Todos os dados deste repositório são inventados: a pessoa, as empresas, os certificados e os links.

## Comece aqui

**Mantenha a sua cópia privada.** Um currículo tem o seu telefone e o seu e-mail, e em um
repositório público qualquer pessoa pode vê-los, inclusive em commits antigos.

1. Selecione **Use this template** > **Create a new repository** e escolha **Private**. Não faça
   um fork: o fork de um repositório público é sempre público.
2. Clone a sua cópia e instale as ferramentas. No macOS:

   ```sh
   brew install go-task ltex-ls-plus
   brew install --cask mactex-no-gui   # TeX Live
   task setup                          # ativa o hook de pre-commit
   ```

3. Escolha os seus idiomas. `content/` tem uma pasta para cada um: `en-US` e `pt-BR`. Se você
   precisa só do português, apague a pasta `content/en-US`, o `README.md` e os selos no início deste
   arquivo, e renomeie este arquivo para `README.md`. Os comandos passam a gerar o currículo em
   português por padrão.
4. Substitua os dados fictícios em `content/pt-BR/`, começando por `contact.tex`. Os comentários no
   início de cada arquivo explicam o que escrever. Se mantiver o inglês, faça o mesmo em
   `content/en-US/`.
5. Em `.vscode/settings.json`, troque as palavras fictícias do dicionário ortográfico, como `Globex`
   e `Initech`, pelas palavras de que o seu currículo precisa. Cada idioma tem a sua própria lista.
6. Para publicar os PDFs pelo GitHub, veja [Publicação](#publicação).

## Uso

```sh
task build CV_LANG=pt-BR              # verifica o LaTeX e a ortografia e gera o layout pastel
task build LAYOUT=ats CV_LANG=pt-BR   # o mesmo, para o layout ats
task build                            # o layout pastel no idioma padrão
task build LAYOUT=ats                 # o layout ats no idioma padrão
task check                            # verifica o LaTeX, gera todos os PDFs e confirma que cada um tem uma página
task spell                            # verifica a ortografia e a gramática
task clean                            # apaga build/
```

No VS Code, instale as extensões recomendadas para gerar e verificar enquanto edita. Elas geram
somente o layout pastel no idioma padrão. Para os outros PDFs, use os comandos acima.

## Edição

- `content/`: o texto, em uma pasta por idioma. Os idiomas não compartilham nada, então, quando
  mudar uma data, um link ou um emprego, mude em cada idioma. Cada arquivo começa com um guia: o
  que escrever ali, o que deixar de fora e como. A maioria dos arquivos vale para os dois layouts,
  mas competências, idiomas e projetos são separados: atualize também `ats-skills.tex` e
  `ats-additional.tex`.
- `layouts/`: quais seções cada layout tem e em que ordem.
- `style/`: a aparência de cada layout. Para mudar a cor do layout pastel, edite
  `\ExecuteOptions{blue}` em `pastelcv.cls`.
- `.vscode/settings.json`: o dicionário ortográfico. Adicione aqui as palavras desconhecidas.

## Publicação

O GitHub Actions pode publicar os PDFs como uma release do GitHub. Isso é **somente para
repositórios privados**, por isso está comentado aqui. Para ativar na sua cópia privada, descomente
os blocos entre as linhas `PRIVATE REPO ONLY`, removendo somente o primeiro `# ` de cada linha:

1. Em `.github/workflows/check.yml`, a etapa `Save the PDFs`.
2. Em `.github/workflows/release.yml`, o job `publish`. Troque `jane_doe` pelo seu nome ali: ele faz
   parte do nome dos arquivos PDF.

Depois, faça commit de tudo e execute:

```sh
task release VERSION=v2027.01 MSG="O que mudou"
task release VERSION=v2027.01-acme MSG="Enviado para a Acme em 2027-01-15"
```

Isso executa as verificações e envia uma tag. Em seguida, o GitHub Actions publica os PDFs, com
`MSG` como as notas. Se você não ativou a publicação, ele só executa as verificações de novo.

## Licença

Este modelo está sob a [licença MIT](LICENSE), exceto `style/pastelcv.cls` e `style/pastelcv.sty`.
Eles são baseados no
[Pastel CV](https://www.overleaf.com/latex/templates/pastel-cv/ygmdxppqvdyx), de Sarah Lang
(LaTeX Ninja), e estão sob a [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/deed.pt-br).
Eles foram alterados: as fontes e a configuração da página foram movidas para a classe, e foram
adicionados comandos para compartilhar o texto com o layout ats e para imprimir versaletes com
acentos. Se você publicar uma cópia deles, mantenha este crédito.
