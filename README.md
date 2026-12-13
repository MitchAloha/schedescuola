# schedescuola

Package LaTeX personale per creare **schede didattiche per le scuole medie**:
spazi per le risposte, scelta multipla, notazione matematica di base,
retta numerica e reticolo quadrettato.

## Cosa contiene

| Comando / ambiente | A cosa serve |
|---|---|
| `\rispondi[n]` | Righe vuote per la risposta (default 1 riga) |
| `\spaziocalcolo[altezza]` | Riquadro vuoto per i calcoli |
| `sceltamultipla` (ambiente) | Lista con quadratini ☐ per esercizi a scelta multipla |
| `\dis{a}{b}` | Frazione grande `\dfrac{a}{b}` |
| `\radq{x}` | Radice quadrata rapida |
| `\gradi` | Simbolo di grado (es. `90\gradi`) |
| `\perimetro`, `\area` | Simboli corsivi per perimetro e area |
| `\percento{n}` | Scrive `n %` con spaziatura corretta |
| `\R`, `\N`, `\Z`, `\Q` | Insiemi numerici (ℝ, ℕ, ℤ, ℚ) |
| `\ra` | Freccia `\rightarrow` (→) |
| `\funz` | Notazione funzione: ℝ→ℝ, x↦ |
| `\rettaZ` | Retta numerica orientata da −10 a 10 (tikz) |
| `\quadrettato{n}` | Reticolo quadrettato di `n` righe, largo quanto il testo, quadretti da 0.5 cm |

Vedi `esempio.tex` per un documento completo che li usa tutti.

## Requisiti

Il package richiede (quasi certamente già inclusi nella tua distribuzione LaTeX):
`amsmath`, `amssymb`, `tikz`, `geometry`, `changepage`.

Se vuoi scrivere in italiano (sillabazione, "Capitolo" → "Capitolo", ecc.)
aggiungi nel tuo documento, **prima** di `\usepackage{schedescuola}`:

```latex
\usepackage[italian]{babel}
```

(il package non lo impone, per non entrare in conflitto se lo carichi già
con altre opzioni).

## Installazione

### Opzione A — script automatico

```bash
git clone https://github.com/TUO-USERNAME/schedescuola.git
cd schedescuola
chmod +x install.sh
./install.sh
```

### Opzione B — manuale

Trova la tua cartella `texmf` personale:

```bash
kpsewhich -var-value=TEXMFHOME
```

Copia il file lì dentro, nella sottocartella giusta:

```bash
mkdir -p "$(kpsewhich -var-value=TEXMFHOME)/tex/latex/schedescuola"
cp schedescuola.sty "$(kpsewhich -var-value=TEXMFHOME)/tex/latex/schedescuola/"
texhash "$(kpsewhich -var-value=TEXMFHOME)"   # su MiKTeX: mktexlsr, oppure
                                                # MiKTeX Console → Refresh FNDB
```

### Opzione C — Overleaf

Scarica `schedescuola.sty` da questo repository e caricalo nella cartella
principale del tuo progetto Overleaf. Non serve altro: `\usepackage{schedescuola}`
funzionerà perché il file si trova nella stessa cartella del tuo `.tex`.

## Uso

```latex
\documentclass{article}
\usepackage[italian]{babel}
\usepackage{schedescuola}

\begin{document}

Calcola $\dis{3}{4} + \dis{1}{2}$.
\rispondi[2]

\rettaZ

\end{document}
```

Compila con `pdflatex` (o `xelatex`/`lualatex`) due volte se usi riferimenti
incrociati o la tabella dei contenuti; per un documento semplice come questo
basta una compilazione.

## Aggiornare il package

Se hai installato con lo script (opzione A) e lo hai clonato dentro la tua
cartella `texmf` (invece che altrove), ti basta:

```bash
git pull
texhash "$(kpsewhich -var-value=TEXMFHOME)"
```

## Licenza

Distribuito con licenza [LPPL 1.3c](https://www.latex-project.org/lppl/) —
la licenza standard per i package LaTeX. Significa che chiunque può usarlo,
modificarlo e ridistribuirlo liberamente, a patto di rinominarlo se distribuisce
una versione modificata in modo incompatibile.

## Contribuire

Suggerimenti e correzioni benvenuti: apri una issue o una pull request.
