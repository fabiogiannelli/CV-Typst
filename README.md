# CV Typst

## Struttura della cartella

```
CV-Typst/
├── cv/                         tutte le versioni del CV
│   ├── penpot/                 CV finale (design Penpot)
│   │   ├── fabio_giannelli_cv.pdf       <- da inviare
│   │   ├── avatar_square_srgb.jpg       foto in sRGB per il file Penpot
│   │   ├── archivio/                    versioni precedenti
│   │   └── figma/                       asset e riferimenti di design
│   └── typst/                  CV in Typst (single column) + PDF
└── recruiting/                 parte tecnica per l'invio delle mail
    ├── send_cv.py              invio/bozze Gmail (dry-run di default)
    ├── contacts.csv, template_it.txt, template_en.txt
    ├── assets/                 link al CV finale (cv/penpot/...)
    ├── cover-letter/           template Typst (stile del CV) e PDF IT/EN
    │   ├── style.typ, fonts/   stile condiviso e font Work Sans (OFL)
    │   └── archivio/           vecchie cover letter
    └── bin/cv                  genera la cover letter personalizzata
```

`~/.local/bin/cv` è un link a `recruiting/bin/cv`.
`contacts.csv` e `sent_log.csv` sono in `.gitignore` (dati personali).

## Cover letter italiana personalizzata

Il comando `cv` genera un PDF a partire dal template Typst italiano, inserendo il nome dell'azienda nell'intestazione e nel testo finale.

```sh
cv --company-name "Nome Azienda"
```

Il file viene creato nella cartella corrente. Per scegliere il percorso:

```sh
cv --company-name "Nome Azienda" --output ~/Desktop/cover-letter.pdf
```

Il template originale non viene modificato: il nome viene passato a Typst come parametro in fase di compilazione.

Il comando usa il template `recruiting/cover-letter/fabio_giannelli_cover_letter_it.typ`.
