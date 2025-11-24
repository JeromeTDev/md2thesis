#!/bin/bash

# Alle Markdown-Dateien in Reihenfolge
INPUT_FILES=(
	"00_Deckblatt.md"
	"01_Einleitung.md"
	"02_Grundlagen.md"
	"03_Spezifikation.md"
	"04_Implementierung.md"
	"05_Benutzerleitfaden.md"
	"06_Evaluation.md"
	"07_Quellen.md"
	"08_Fazit.md"
)

METADATA="metadata.yaml"
OUTPUT="Bachelorarbeit.pdf"
PDF_ENGINE="xelatex"

# Temp-Ordner für konvertierte MDs
TMPDIR="$(mktemp -d)"
cleanup() { rm -rf "$TMPDIR"; }
trap cleanup EXIT

# Funktion: Obsidian Links & Bilder konvertieren
convert_obsidian_md() {
	in="$1"
	out="$2"
	perl -0777 -pe '
    # ![[img|100x200]] -> ![](img){width=100px height=200px}
    s{!\[\[([^|\]]+)\|([0-9]+)x([0-9]+)\]\]}{![]($1){width=$2px height=$3px}}g;
    # ![[img|100]] -> ![](img){width=100px}
    s{!\[\[([^|\]]+)\|([0-9]+)\]\]}{![]($1){width=$2px}}g;
    # ![[img]] -> ![](img)
    s{!\[\[([^\]]+)\]\]}{![]($1)}g;
    # [[Ziel|Alias]] -> [Alias](Ziel)
    s{\[\[([^|\]]+)\|([^\]]+)\]\]}{[$2]($1)}g;
    # [[Ziel]] -> [Ziel](Ziel)
    s{\[\[([^\]]+)\]\]}{[$1]($1)}g;
  ' "$in" >"$out"
}

# Konvertiere alle Kapitel
CONVERTED=()
for f in "${INPUT_FILES[@]}"; do
	out="$TMPDIR/$(basename "$f")"
	convert_obsidian_md "$f" "$out"
	CONVERTED+=("$out")
done

# Pandoc Aufruf
pandoc \
	"${CONVERTED[@]}" \
	--metadata-file="$METADATA" \
	--pdf-engine="$PDF_ENGINE" \
	--citeproc \
	--toc --toc-depth=2 \
	-o "$OUTPUT"

echo "✅ Fertig: $OUTPUT"
