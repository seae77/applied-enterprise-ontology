# Applied Enterprise Ontology & Autonomous Systems

Sebastian Aeschbach · Geneva, Switzerland

A grocer has counted thirty-eight cartons. The portal reports forty. What does the supplier still owe her? This textbook follows the discrepancy from the dock to the register and asks what evidence would justify an autonomous system in closing the order.

## Reading the book

The [preface and contents](docs/index.md) link to 21 chapters in seven parts. Begin with [the grocer’s order](docs/part1_foundations/01_realism_and_drift.md), follow the [settlement argument](docs/part3_closure_calculus/08_rule_table_k_settlement.md), or work through the [jar and tray case](docs/part6_case_studies/17_ecommerce_erp_case_study.md). The five appendices include the formal reference, Rule Table K, executable Python exercises, graph and validation examples, and a glossary.

The [public site](https://seae77.github.io/applied-enterprise-ontology/) tracks the default branch. Local builds reflect the checked-out manuscripts.

## Building both editions

Edit the Markdown under `docs/` and the shared SVG illustrations in `docs/images/`. The combined PDF collects all numbered chapters in order and the lettered appendices. Chapters 1 and 2 use page-sized teaching units. Later chapters flow across pages. Keep the image descriptions in Markdown for screen readers and put the numbered figure caption directly below the image.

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
python print/book.py --chapter 17
```

The chapter option accepts 1 through 21. PDFs go to `site/pdf/` by default. A clean MkDocs build replaces that directory. Use `--out PATH` to write elsewhere. Each PDF records the source revision in its keywords. The cover and page layout are in `print/`. No chapter text is authored there.

Text and illustrations are licensed under [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/). Code is licensed under MIT.
