"""Typeset the entire web book with Pandoc and Typst."""
import argparse
from pathlib import Path
import subprocess

import typst

ROOT = Path(__file__).resolve().parents[1]
DOCS = ROOT / "docs"
CHAPTERS = {int(p.name[:2]): p for p in DOCS.glob("part*/*_*.md")}
APPENDICES = sorted((DOCS / "appendices").glob("appendix_*.md"))
TITLES = {
    1: "Chapter_01_Semantic_Drift_and_Realism",
    2: "Chapter_02_Upper_Ontologies_BFO_IAO",
}


def convert(markdown):
    return subprocess.run(
        ["pandoc", "-f", "markdown-auto_identifiers-raw_attribute-raw_tex",
         "-t", "typst", "--wrap=none", "--syntax-highlighting=none"],
        input=markdown, text=True, encoding="utf-8", check=True,
        stdout=subprocess.PIPE, cwd=DOCS,
    ).stdout


def chapter(number, path):
    manuscript = path.read_text(encoding="utf-8")
    # The opening two chapters were composed as self-contained teaching
    # plates. Subsequent chapters use a continuous text area.
    if number in (1, 2):
        title, *units = manuscript.split("\n## ")
        body = [convert(title), *(convert("## " + section) for section in units)]
        content = "\n#pagebreak(weak: true)\n".join(body)
    else:
        content = "#continuous[\n" + convert(manuscript) + "\n]"
    return f'#start-chapter({number})\n' + content


def preface():
    index = (DOCS / "index.md").read_text(encoding="utf-8")
    intro = index.split("## Preface\n", 1)[1].split("### Read the chapters", 1)[0]
    opening, routes = intro.split("### Three routes through the book", 1)
    return (convert("# Preface\n" + opening) + "\n#pagebreak(weak: true)\n"
            + convert("## Three routes through the book" + routes))


def render(out, numbers, revision, combined):
    source = ['#import "/print/design.typ": *',
              f'#show: book.with(revision: "{revision}")']
    if combined:
        source.extend(["#cover()", "#contents-page()", preface()])
    source.extend(chapter(n, CHAPTERS[n]) for n in numbers)
    if combined:
        source.extend(chapter(n, p) for n, p in enumerate(APPENDICES, 22))
    # The in-memory file is rooted at the repository. Image links in the
    # manuscripts are relative to each chapter directory on the web.
    document = "\n\n".join(source).replace('image("../images/', 'image("/docs/images/')
    pdf, warnings = typst.compile_with_warnings(document.encode(), root=str(ROOT))
    for warning in warnings:
        print(warning)
    out.parent.mkdir(parents=True, exist_ok=True)
    out.write_bytes(pdf)
    print(out)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--out", type=Path, default=ROOT / "site" / "pdf")
    parser.add_argument("--chapter", type=int, choices=sorted(CHAPTERS))
    args = parser.parse_args()
    revision = subprocess.check_output(
        ["git", "rev-parse", "--short=10", "HEAD"], text=True, cwd=ROOT
    ).strip()
    if subprocess.check_output(["git", "status", "--porcelain"], cwd=ROOT):
        revision += " + local edits"
    if args.chapter:
        name = TITLES.get(args.chapter, CHAPTERS[args.chapter].stem)
        render(args.out / (name + ".pdf"), [args.chapter], revision, False)
    else:
        render(args.out / "Applied_Enterprise_Ontology.pdf", sorted(CHAPTERS), revision, True)


if __name__ == "__main__":
    main()
