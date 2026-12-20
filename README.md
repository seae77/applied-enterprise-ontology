# Applied Enterprise Ontology & Autonomous Systems

Sebastian Aeschbach · Geneva, Switzerland

A grocer has counted thirty-eight cartons. The portal reports forty. What does the supplier still owe her? This textbook follows the discrepancy from the dock to the register and asks what evidence would justify an autonomous system in closing the order.

## Reading the book

The [preface](docs/index.md) introduces the case. The first two chapters contain worked arguments, diagrams, exercises and answers.

1. [Semantic drift and realism](docs/part1_foundations/01_realism_and_drift.md) develops the deletion test, the difference between an attempt and its result, and the evidence needed to support a negative finding.
2. [Basic Formal Ontology, information and reference](docs/part1_foundations/02_upper_ontologies_bfo_iao.md) follows the same goods through repacking, relabelling, transfer and acceptance. It distinguishes BFO, IAO and referent tracking from the book’s enterprise model.

Chapters 3–21 and the appendices are outlines. [The web edition](https://seae77.github.io/applied-enterprise-ontology/) follows the default branch. The [navigation](mkdocs.yml) lists the planned sections.

## Building both editions

Edit the Markdown under `docs/` and the shared SVG illustrations in `docs/images/`. The print edition includes the preface and the two written chapters. Each second-level heading starts a new teaching unit in print. Keep the image descriptions in Markdown for screen readers and put the numbered figure caption directly below the image.

Run these commands in a dedicated Python environment at the root of a Git checkout. The web edition uses MkDocs Material and loads MathJax in the browser.

```sh
python -m pip install -r requirements.txt
python -m mkdocs build --strict
python -m mkdocs serve
```

For the PDFs, install Pandoc on the command path. The reference build uses Pandoc 3.9 and the Python bindings for Typst pinned below. Typst supplies Libertinus Serif and the mathematics fonts. The reference layout uses Gill Sans Nova, Calibri, Arial and Georgia where available. Check pagination after changing fonts or chapter text.

```sh
python -m pip install -r print/requirements.txt
python print/book.py
python print/book.py --chapter 1
python print/book.py --chapter 2
```

PDFs go to `site/pdf/` by default. A clean MkDocs build replaces that directory. Use `--out PATH` to write elsewhere. Each PDF records the source revision in its keywords. The cover and page layout are in `print/`. No chapter text is authored there.

Text and illustrations are licensed under [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/). Code is licensed under MIT.
