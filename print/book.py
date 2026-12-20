"""Typeset the web book's foundations with Pandoc and Typst."""
import argparse
from pathlib import Path
import subprocess

import typst

ROOT = Path(__file__).resolve().parents[1]
DOCS = ROOT / "docs"
CHAPTERS = DOCS / "part1_foundations"
TITLES = {
    1: "Chapter_01_Semantic_Drift_and_Realism",
    2: "Chapter_02_Upper_Ontologies_BFO_IAO",
}


def convert(markdown):
    return subprocess.run(
        ["pandoc", "-f", "markdown-auto_identifiers-raw_attribute-raw_tex",
         "-t", "typst", "--wrap=none"],
        input=markdown, text=True, encoding="utf-8", check=True,
        stdout=subprocess.PIPE, cwd=CHAPTERS,
    ).stdout


def chapter(number):
    path, = CHAPTERS.glob(f"{number:02}_*.md")
    manuscript = path.read_text(encoding="utf-8")
    # Each second-level section is a teaching unit. Keep its heading on a
    # fresh page, with the page break before the PDF navigation anchor.
    title, *units = manuscript.split("\n## ")
    body = [convert(title), *(convert("## " + section) for section in units)]
    return f'#start-chapter({number})\n' + "\n#pagebreak(weak: true)\n".join(body)


def preface():
    index = (DOCS / "index.md").read_text(encoding="utf-8")
    intro = index.split("## Preface\n", 1)[1].split("### Read the chapters", 1)[0]
    return convert("# Preface\n" + intro)


def render(out, numbers, revision, combined):
    source = ['#import "/print/design.typ": *',
              f'#show: book.with(revision: "{revision}")']
    if combined:
        source.extend(["#cover()", "#contents-page()", preface()])
    source.extend(chapter(n) for n in numbers)
    # The in-memory file is rooted at the repository. Image links in the
    # manuscripts are relative to docs/part1_foundations on the web.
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
    parser.add_argument("--chapter", type=int, choices=TITLES)
    args = parser.parse_args()
    revision = subprocess.check_output(
        ["git", "rev-parse", "--short=10", "HEAD"], text=True, cwd=ROOT
    ).strip()
    if subprocess.check_output(["git", "status", "--porcelain"], cwd=ROOT):
        revision += " + local edits"
    if args.chapter:
        render(args.out / (TITLES[args.chapter] + ".pdf"), [args.chapter], revision, False)
    else:
        render(args.out / "Applied_Enterprise_Ontology.pdf", TITLES, revision, True)


if __name__ == "__main__":
    main()
