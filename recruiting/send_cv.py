#!/usr/bin/env python3
"""Invia il CV ai recruiter da contacts.csv via Gmail.

Modalità:
  (default)  dry-run: stampa cosa farebbe
  --drafts   salva le mail come bozze in Gmail (da rivedere e inviare a mano)
  --send     invia davvero (SMTP), con pausa casuale tra un invio e l'altro

Credenziali: variabili d'ambiente GMAIL_USER e GMAIL_APP_PASSWORD
(password per app: https://myaccount.google.com/apppasswords).
Ogni indirizzo viene contattato una sola volta (registro in sent_log.csv).
"""
import argparse, csv, imaplib, os, random, re, shutil, smtplib, subprocess, sys, tempfile, time
from datetime import date, datetime
from email.message import EmailMessage
from email.utils import formatdate, make_msgid
from pathlib import Path

ROOT = Path(__file__).parent
LOG = ROOT / "sent_log.csv"
COVER_DIR = ROOT / "cover-letter"


def load_template(lang):
    path = ROOT / f"template_{lang}.txt"
    if not path.exists():
        sys.exit(f"Template mancante: {path}")
    head, body = path.read_text(encoding="utf-8").split("\n---\n", 1)
    return head.removeprefix("Subject:").strip(), body.strip() + "\n"


def read_log():
    if not LOG.exists():
        return []
    with LOG.open(newline="", encoding="utf-8") as f:
        return list(csv.DictReader(f))


def append_log(email, mode):
    new = not LOG.exists()
    with LOG.open("a", newline="", encoding="utf-8") as f:
        w = csv.writer(f)
        if new:
            w.writerow(["email", "date", "mode"])
        w.writerow([email.lower(), datetime.now().isoformat(timespec="seconds"), mode])


def cover_letter_pdf(row, outdir):
    """Compila la cover letter Typst (it/en) con il nome dell'azienda del contatto."""
    company = (row.get("company") or "").strip()
    if not company:
        sys.exit(f"Cover letter automatica: manca l'azienda per {row['email']} (colonna company o --company).")
    if not shutil.which("typst"):
        sys.exit("Typst non trovato (brew install typst).")
    lang = (row.get("language") or "it").strip().lower()
    src = COVER_DIR / ("fabio_giannelli_cover_letter_it.typ" if lang == "it" else f"fabio_giannelli_cover_letter{'' if lang == 'en' else '_' + lang}.typ")
    if not src.exists():
        sys.exit(f"Template cover letter mancante per '{lang}': {src}")
    safe = re.sub(r"[^A-Za-z0-9_.-]", "", re.sub(r"[\s/:]+", "_", company)) or "company"
    out = Path(outdir) / f"fabio_giannelli_cover_letter_{safe}.pdf"
    subprocess.run(["typst", "compile", "--font-path", str(COVER_DIR / "fonts"),
                    "--input", f"company-name={company}", str(src), str(out)], check=True)
    return str(out)


def build(user, row, attachments, test=False):
    lang = (row.get("language") or "it").strip().lower()
    subject, body = load_template(lang)
    name = (row.get("name") or "").strip()
    ctx = {
        "first_name": name.split()[0] if name else "",
        "greeting": (("Hi " if lang == "en" else "Buongiorno ") + name.split()[0]) if name
                    else ("Good morning" if lang == "en" else "Salve"),
        "name": name,
        "company": (row.get("company") or "").strip() or ("your company" if lang == "en" else "la vostra azienda"),
    }
    msg = EmailMessage()
    msg["From"] = f"Fabio Giannelli <{user}>"
    msg["To"] = user if test else row["email"].strip()
    msg["Subject"] = (f"[TEST → {row['email'].strip()}] " if test else "") + subject.format(**ctx)
    msg["Date"] = formatdate(localtime=True)
    msg["Message-ID"] = make_msgid()
    msg.set_content(body.format(**ctx))
    for p in attachments:
        p = Path(p)
        msg.add_attachment(p.read_bytes(), maintype="application", subtype="pdf", filename=p.name)
    return msg


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--contacts", default=str(ROOT / "contacts.csv"))
    ap.add_argument("--cv", default=str(ROOT / "assets" / "fabio_giannelli_cv.pdf"))
    ap.add_argument("--cover-letter", nargs="?", const="auto", metavar="PDF",
                    help="allega una cover letter: senza valore la genera con Typst (lingua e azienda del contatto, "
                         "placeholder [Company name] sostituito); con un percorso allega quel PDF")
    g = ap.add_mutually_exclusive_group()
    g.add_argument("--drafts", action="store_true")
    g.add_argument("--send", action="store_true")
    ap.add_argument("--limit", type=int, default=20, help="max mail per giorno (default 20)")
    ap.add_argument("--min-delay", type=int, default=45)
    ap.add_argument("--max-delay", type=int, default=120)
    ap.add_argument("--to", help="invia solo a questo indirizzo (preso da contacts.csv, o ad hoc con --name/--company/--language)")
    ap.add_argument("--force", action="store_true", help="reinvia anche a chi è già in sent_log.csv")
    ap.add_argument("--test", action="store_true",
                    help="manda la mail a te stesso (GMAIL_USER) invece che al contatto; non scrive nel registro né conta nel limite giornaliero")
    ap.add_argument("--name", default="")
    ap.add_argument("--company", default="")
    ap.add_argument("--language", "--lang", dest="language",
                    help="lingua del corpo mail (it, en, ...): forza il template_<lingua>.txt per tutti, ignorando il CSV")
    a = ap.parse_args()

    auto_cover = a.cover_letter == "auto"
    attachments = [a.cv] + ([a.cover_letter] if a.cover_letter and not auto_cover else [])
    for p in attachments:
        if not Path(p).exists():
            sys.exit(f"Allegato non trovato: {p}")

    log = read_log()
    done = {r["email"] for r in log}
    today = date.today().isoformat()
    sent_today = sum(1 for r in log if r["date"].startswith(today) and r["mode"] == "send")

    rows = []
    if Path(a.contacts).exists():
        with open(a.contacts, newline="", encoding="utf-8") as f:
            rows = [r for r in csv.DictReader(f) if r.get("email", "").strip()]
    if a.to:
        target = a.to.strip().lower()
        rows = [r for r in rows if r["email"].strip().lower() == target]
        if not rows:
            rows = [{"email": a.to.strip(), "name": a.name, "company": a.company, "language": a.language or "it"}]
        elif a.name or a.company:
            rows[0] = {**rows[0], **{k: v for k, v in (("name", a.name), ("company", a.company)) if v}}
    if a.language:
        rows = [{**r, "language": a.language} for r in rows]
    skip_done = not (a.force or a.test)
    todo = [r for r in rows if not skip_done or r["email"].strip().lower() not in done]
    budget = max(0, a.limit - sent_today) if (a.send and not a.test) else a.limit
    todo = todo[:budget]
    print(f"{len(rows)} contatti, {len(rows)-len(todo)} saltati/già fatti, {len(todo)} da processare "
          f"(inviate oggi: {sent_today}, limite: {a.limit})")
    if not todo:
        return

    user = os.environ.get("GMAIL_USER", "giannellifabio93@gmail.com")
    pwd = os.environ.get("GMAIL_APP_PASSWORD")
    if (a.send or a.drafts) and not pwd:
        sys.exit("Imposta GMAIL_APP_PASSWORD (password per app Google).")

    smtp = imap = None
    if a.send:
        smtp = smtplib.SMTP_SSL("smtp.gmail.com", 465)
        smtp.login(user, pwd)
    elif a.drafts:
        imap = imaplib.IMAP4_SSL("imap.gmail.com")
        imap.login(user, pwd)

    tmp = tempfile.mkdtemp(prefix="cover_")
    try:
        for i, row in enumerate(todo, 1):
            extra = [cover_letter_pdf(row, tmp)] if auto_cover else []
            msg = build(user, row, attachments + extra, test=a.test)
            label = f"[{i}/{len(todo)}] {msg['To']} — {msg['Subject']} (allegati: {', '.join(x.get_filename() for x in msg.iter_attachments())})"
            if a.send:
                smtp.send_message(msg)
                if not a.test: append_log(row["email"], "send")
                print("INVIATA ", label)
                if i < len(todo):
                    time.sleep(random.randint(a.min_delay, a.max_delay))
            elif a.drafts:
                imap.append("[Gmail]/Drafts", "\\Draft", imaplib.Time2Internaldate(time.time()), msg.as_bytes())
                if not a.test: append_log(row["email"], "draft")
                print("BOZZA   ", label)
            else:
                print("DRY-RUN ", label)
                if i == 1:
                    print("-" * 60 + "\n" + msg.get_body().get_content() + "-" * 60)
    finally:
        shutil.rmtree(tmp, ignore_errors=True)
        if smtp: smtp.quit()
        if imap: imap.logout()


if __name__ == "__main__":
    main()
