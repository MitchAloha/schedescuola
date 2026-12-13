#!/bin/bash
# Installa schedescuola.sty nella cartella texmf personale dell'utente.
set -e

DEST_ROOT="$(kpsewhich -var-value=TEXMFHOME 2>/dev/null)"
if [ -z "$DEST_ROOT" ]; then
  echo "Impossibile determinare TEXMFHOME. È installato TeX Live o MiKTeX?"
  exit 1
fi

DEST="$DEST_ROOT/tex/latex/schedescuola"
mkdir -p "$DEST"
cp "$(dirname "$0")/schedescuola.sty" "$DEST/"

echo "Copiato in: $DEST"

if command -v texhash >/dev/null 2>&1; then
  texhash "$DEST_ROOT"
elif command -v mktexlsr >/dev/null 2>&1; then
  mktexlsr
else
  echo "Aggiorna manualmente il database dei file (MiKTeX Console -> Refresh FNDB)."
fi

echo "Fatto. Prova con: \\usepackage{schedescuola} nel tuo documento."
