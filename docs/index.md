# Applied Enterprise Ontology & Autonomous Systems

**Sebastian Aeschbach** · Geneva, Switzerland

## Preface

A grocer signs for a pallet. The driver asks her to enter the number of cartons. She writes *38*, crosses it out, writes *40*, and hands back the pen. What changed in the yard while she was writing?

There is a tempting answer. Only the record changed. Now suppose the two cartons were behind the cab, and the driver passed them down while she was counting. Or suppose she had agreed to accept thirty-eight in full satisfaction and the form had no place to say so. Each story leaves the clerk with the same last number. Each calls for a different response.

This book is about the work that a competent clerk does before entering a number. She identifies what is being counted, asks whose account it is, and knows when a signature does more than report a fact. An autonomous system needs a way to preserve these distinctions when the clerk is no longer there to supply them.

### How to read this book

Start with the question *What would have to change for the answer to be different?* In Chapter 1 we vary one incident at a time. We can then say why moving two cartons, amending a record and releasing a supplier from a duty solve different problems. Chapter 2 asks how to describe the participants, events, inscriptions and claims precisely enough that the distinctions survive a change of system.

The order matters. Our account of what a supplier owes should still make sense in an office equipped with nothing more than paper, ink and a counter. The engineering problem comes afterwards. Which observations would justify a machine in recording that the supplier had performed?

The cases are constructed. Their trading rules are stated wherever an outcome depends on them. You can challenge a conclusion by changing one rule and working out which parts of the argument survive. Keep a pencil beside you. Several of the most useful answers are pairs of histories that look exactly alike on a screen.

### Three routes through the book

**For the reader starting with the office.** Read Chapters 1–6 in order. In Chapter 5 try drawing the routes taken by the picking instruction before looking at the answer. Then take the executive’s message in Chapter 18 and decide what you would put on the office board. The hardest sentence to interpret is often the one everyone in the office finds obvious.

**For the reader building a system.** Begin with the two handovers and Rule Table K in Chapter 8. Read Chapter 9 before designing a writer. Chapters 10–13 and Appendix D use small graphs that you can change a statement at a time. Once your query gives forty, try to make it give a wrong answer while every submitted record still passes validation.

**For the reader responsible for a decision.** Follow the two case studies in Chapters 17 and 18. Ask which person could challenge each conclusion and what that person could inspect. Chapters 19–21 examine what survives proof, audit and migration. The last chapter returns to the grocer at the receiving dock.

### Working with the examples

The six formal arguments are collected in Appendix A. Table K appears twice for different purposes. Chapter 8 derives the choices through cases. Appendix B is a reference to keep open while specifying a task. Appendix C gives executable exercises in Python. Appendix D contains the graph, shapes and message schema. The glossary in Appendix E points back to the discussions.

The symbols are introduced where the need for them first arises. Read each formula aloud. If two people agree on the symbols and disagree about what the clerk should do, find the noun to which each of them is pointing. It may be the receipt, the delivery, the duty or the evidence. That small exercise is much of the practice of applied ontology.

### Read the chapters

#### I · Foundations

- [1. Semantic drift and realism](part1_foundations/01_realism_and_drift.md)
- [2. Basic Formal Ontology, information and reference](part1_foundations/02_upper_ontologies_bfo_iao.md)
- [3. Three strata and seven sublayers](part1_foundations/03_tri_stratum_model.md)

#### II · Social acts and obligations

- [4. What a promise changes](part2_social_acts/04_speech_acts_reinach_searle.md)
- [5. Document acts and the life of a copy](part2_social_acts/05_document_acts_dacts.md)
- [6. What ought to be and who ought to act](part2_social_acts/06_tunsollen_seinsollen.md)

#### III · Evidence and settlement

- [7. What an empty list can prove](part3_closure_calculus/07_epistemic_hygiene.md)
- [8. Rule Table K and settlement](part3_closure_calculus/08_rule_table_k_settlement.md)
- [9. Who may change the register?](part3_closure_calculus/09_control_zones.md)

#### IV · Knowledge representation

- [10. A graph of the handovers](part4_tech_stack/10_semantic_web_owl_shacl.md)
- [11. Where to keep a graph](part4_tech_stack/11_graph_databases.md)
- [12. What a schema can promise](part4_tech_stack/12_shacl_linkml.md)
- [13. Identity across institutions](part4_tech_stack/13_industry_ontologies.md)

#### V · Governing autonomous systems

- [14. A language model at the order desk](part5_neuro_symbolic/14_neuro_symbolic_pattern.md)
- [15. What a Git history establishes](part5_neuro_symbolic/15_git_as_institutional_log.md)
- [16. Deciding what a change authorises](part5_neuro_symbolic/16_coding_gate.md)

#### VI · Enterprise cases

- [17. The jar, the tray and the order](part6_case_studies/17_ecommerce_erp_case_study.md)
- [18. The executive’s unfinished work](part6_case_studies/18_executive_task_governance.md)

#### VII · Verification and governance

- [19. What a reasoner can prove](part6_enterprise_governance/19_automated_reasoning.md)
- [20. A rule, a jurisdiction and a date](part6_enterprise_governance/20_regulatory_compliance.md)
- [21. Moving the register without losing the case](part6_enterprise_governance/21_kg_modernization.md)

#### Appendices

- [A. Formal reference for the six arguments](appendices/appendix_a_axioms.md)
- [B. Rule Table K in use](appendices/appendix_b_table_k.md)
- [C. An executable settlement exercise](appendices/appendix_c_code.md)
- [D. A laboratory dataset and two schemas](appendices/appendix_d_schemas.md)
- [E. Glossary and reading index](appendices/appendix_e_glossary.md)
