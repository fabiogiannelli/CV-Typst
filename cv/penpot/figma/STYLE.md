# Design system estratto dal Figma (frame CV, 595×842 pt)

Fonte: `file.json` (modificato il 2025-10-18). Font unico: **Work Sans** (400 / 700).

## Palette
| Ruolo | Colore |
|---|---|
| Sfondo pagina / card bianche | `#ffffff` |
| Pallino skill alto | `#8bdeb4` |
| Pallino skill medio | `#aac391` |
| Pallino skill basso | `#f5dc99` (PHP: `#ccb28b`) |
| Pallino vuoto / pill "From-To" grigie | `#d9d9d9` |
| Verde acqua di accento (titoli, bachelor) | `#99e5d3`, `#9cde77`, `#b5fdc9`, `#ccfbee`, `#c7fffb` |
| Nome (titolo) | `#9ed9c9` |
| Testo corpo (grigio) | `#868686` (58 occorrenze), `#757575` |
| Testo su card scure | `#ffffff`, `#c7fffb`, `#f3f4ed` |

## Gradienti card (lineari, verticali)
- Teal: `#9ddac9 → #84b9aa` (BPER, Teaching)
- Teal scuro: `#77c1b0 → #35413e` (Stellantis)
- Azzurro: `#a5eff3 → #90a7aa`
- Menta→grigio: `#cbfff3 → #d9d9d9` (MasterZ)
- Menta→bianco: `#b0ddd3 → #f3f6f5`, `#edffe9 → #fff`
- Verde→ciano: `#afffad → #76efff`
- Introducing me: `#ccfbee → #ecffe1`

## Tipografia
| Uso | Dimensione / peso |
|---|---|
| Nome | 27 / 700 |
| Sottotitolo | 16 / 400 |
| Titolo sezione (Experiences, Skills) | 14–18 / 700 |
| Titolo card | 11–14 / 700 |
| Pill date "From/To" | 7 / 700 |
| Corpo card | 5–6 / 400 (bold per keyword) |
| Box "What I've learned" | 4.5–6 / 400-700 |

## Forme ed effetti
- Raggi: card 17–20, contenitore grande 30, pill date 12, parti con raggi asimmetrici (`[17,0,0,17]`, `[0,0,20,20]`, `[0,17,0,17]`…).
- Ombre: drop shadow `0 0 4 #000 25%` su quasi tutte le card (31 usi), inner shadow `0 0 4`/`0 2 4`/`3 2 4 #c8c8c8` per profondità.
- Nessuno stroke: tutto è fill + ombra.

## Struttura card esperienza
Ogni card = **Whole Rect** (gradiente, raggio 17–20) + titolo + logo (rettangolo con fill immagine) + pill `FromTo` (rect bianco/grigio con raggio a sinistra + 2 testi) + testo descrizione + opzionale **LearnedBox** (rettangolo bianco in basso, raggi `[0,0,20,20]`) con "What I've learned".
Le card si sovrappongono e si incastrano a collage dentro il contenitore bianco (365×705 @ 42,116).

## Layout
- Header: nome + ruolo a sinistra, riquadro contatti (forma vettoriale 233×62, `header_shape.svg`) a destra.
- Colonna sinistra (42→407): "Experiences" con 10 card a collage.
- Colonna destra (405→555, 150 pt): Introducing me, Bachelor, Skills (Languages, Frameworks & Libraries, Not rated).
- Skill: riga = testo 60 pt + gruppo 5 ellissi (48 pt larghezza, passo ~9.6), mezzo pallino per valori .5.

## Implicazioni per il nuovo layout
Il collage a incastro è la parte fragile: card con altezza fissa e sovrapposizioni manuali. Per più esperienze conviene una griglia a 2 colonne con altezze calcolate dal contenuto, mantenendo gradiente, ombra, pill e logo.
