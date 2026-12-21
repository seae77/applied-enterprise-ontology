# A rule, a jurisdiction and a date

An auditor asks a bank to explain a report submitted eighteen months ago. The bank can reproduce the figure to the last cent. It can show who pressed the button. It can even demonstrate that the program used today gives the same number.

The auditor wants to know why the bank included one subsidiary and excluded another. The two had identical balances. Interchanging them leaves the total exactly where it was.

A regulatory ontology has to represent the basis on which things are included, excluded, classified and attributed. The result is most valuable on the day when getting the number right by accident is no longer good enough.

## 20.1 From a provision to a decision

An official text is a source. An interpretation identifies what its provisions require in a set of circumstances. An applicability assessment connects an actual party, role, activity, jurisdiction and date to those conditions. An operational control implements part of the resulting requirement. An execution record reports what the control did.

Draw a separate node for each step. Where a firm exercises judgement, identify the interpretation, its authorising process and its period of use. A published provision can acquire an amendment, a later application date, a transitional measure or a more specific implementing rule. A link to a web page headed *current version* is inadequate for reconstructing a historical decision.

| Record | Question it should answer |
| --- | --- |
| Provision and edition | Which text, jurisdiction and part? |
| Interpretation | Which conditions, exceptions and definitions matter? |
| Application | Which party, role and activity on which date? |
| Control | What operation tests or implements the condition? |
| Evidence | What happened in the case under examination? |
| Finding | What follows, on whose authority and subject to what limits? |

The following examples are exercises in representation. They refer to specified provisions and use invented institutions and amounts. They do not determine the legal position of a particular business. An operational decision needs the applicable text and implementing measures for its jurisdiction and date, together with a competent assessment of the facts.

## 20.2 The EU AI Act and three meanings of logging

Consider a hypothetical provider that supplies a system to another organisation, its deployer. For this exercise assume the relevant high-risk requirements apply to this system and date. In a real file that assumption would itself need reasons, including the intended purpose, the classification provisions and the applicable timetable. See [Regulation (EU) 2024/1689](https://eur-lex.europa.eu/eli/reg/2024/1689/oj/eng) and the Commission’s [Article 6 navigation](https://ai-act-service-desk.ec.europa.eu/en/ai-act/article-6).

[Article 12](https://ai-act-service-desk.ec.europa.eu/en/ai-act/article-12) addresses technical capacity to log relevant events automatically during the life of a high-risk system. An examiner could ask to see a representative operation, the event it produces, the system edition, and the way that event supports the required traceability. The ability to record and the successful capture of a particular occasion are already two different questions.

[Article 19](https://ai-act-service-desk.ec.europa.eu/en/ai-act/article-19) concerns the provider’s keeping of automatically generated logs within its control. [Article 26(6)](https://ai-act-service-desk.ec.europa.eu/en/ai-act/article-26) addresses deployers and the logs under their control. The provisions include a period appropriate to the purpose, a six-month minimum in the stated general case and qualifications for applicable law, including personal data law. Preserve those conditions when modelling the rule. A six-month deletion job would express a different proposition from a qualified minimum.

### A counterexample at the service boundary

The provider retains a log of model invocations. The deployer operates a local queue in which a human can redirect a case before the model runs. An investigator requests the history of a case that remained in that queue. The provider’s log contains no event.

What can that absence establish? If the provider’s records are complete for the relevant service, no invocation with the identified key may have reached that service. A person may nevertheless have redirected the case locally. The investigator needs the deployer’s route history to decide what happened there. Whether a particular record is required by a particular provision is an additional question of scope.

To model the situation, give the system edition, activity, log stream, event and controlling party distinct identifiers. Record when capture was available and when the evidence was last readable. An administrator showing that logging is enabled today has established a fact about today’s configuration.

## 20.3 MiFID II and MiFIR

A fictional investment firm receives an order, records an execution and transmits a report. The three events might occur only seconds apart. Each has different participants and a different test of completeness.

[Article 16(6) of MiFID II, Directive 2014/65/EU](https://eur-lex.europa.eu/eli/dir/2014/65/oj/eng) concerns records of services, activities and transactions sufficient for supervisory purposes. The legal analysis of a particular firm also needs the relevant domestic implementation of the directive. [Article 26 of MiFIR, Regulation 600/2014](https://eur-lex.europa.eu/eli/reg/2014/600/oj/eng) is the starting point here for transaction reporting by investment firms within its scope. Identify the executing party, instrument, transaction and relevant exclusions before generating a reporting obligation.

The distinction matters when the compliance officer asks for the denominator of a completeness rate. Counting submitted reports starts too late. Begin with the events independently assessed as reportable under the applicable edition. Link them to the reports, corrections and dispositions that purport to cover them.

### A reconciliation in which the totals agree

Suppose the exercise calls for exactly one accepted current report for each of four executions, A through D. The reporting queue shows four accepted messages. Their references are A, B, B and D.

| Execution | Accepted references | Assessment under the exercise rule |
| --- | --- | --- |
| A | 1 | Covered |
| B | 2 | Investigate duplication or correction |
| C | 0 | Coverage missing |
| D | 1 | Covered |

Three distinct executions have a corresponding message. Two have exactly one. Four messages were accepted. Each number answers a different question. If the second B is a valid replacement for the first, the number of current reports must be recomputed from the correction history. C is still missing.

The technical standards in [Delegated Regulation (EU) 2017/590, Article 15](https://eur-lex.europa.eu/eli/reg_del/2017/590/oj/eng) illustrate why detecting omissions, errors and duplicates warrants attention. The example’s one-to-one convention is a teaching assumption. Real reporting relationships require the applicable rules for the transaction and reporting chain.

## 20.4 Basel and the lineage of a number

The [Basel Framework](https://www.bis.org/basel_framework/) sets out international prudential standards. The [risk-based capital chapters](https://www.bis.org/committees/bcbs/basel-framework/standard/rbc?allChapters=true) distinguish credit, market and operational risk components. A local implementation must identify the governing supervisory regime, scope of consolidation, applicable approach and version. A label such as *Basel III* or the informal *Basel IV* is too coarse to reproduce a calculation.

Here is a deliberately simplified weighted sum for studying lineage. Use fictional exposures of 100 and 200 in the same reporting unit. Give them classroom weights of 20 per cent and 50 per cent. These invented inputs do not state regulatory calibrations.

$$
100(0.20)+200(0.50)=120.
$$

Reverse the classifications and the result becomes $100(0.50)+200(0.20)=90$. A change in classification has changed the answer by 30 with no change to either exposure amount. Now use two exposures of 100. Reversing the same assignments leaves a total of 70 either way. This is the auditor’s puzzle at the beginning of the chapter.

For each contribution keep the exposure identity, measure, currency basis, consolidation entity, applicable approach, classification decision and the selected parameter source. Record intermediate transformations. A reader should be able to travel backwards from the contribution to the observation and forwards from a corrected classification to the affected reports.

The [Basel Committee’s principles for effective risk data aggregation and risk reporting](https://www.bis.org/publ/bcbs239.htm) provide a richer context for questions about accuracy, completeness and timeliness. In the classroom case we can ask whether every intended entity contributed, whether each contribution was properly classified and when the last correction entered the view. Agreement on the aggregate answers none of these on its own.

## 20.5 A change of rule halfway through a case

A policy office records on 10 April that a new interpretation is to apply from 1 May. An order is received on 29 April, executed on 2 May and corrected on 6 May. Which edition applies?

A generic variable called *case date* cannot answer. A rule governing intake may select receipt. A rule governing an execution may select execution time. A correction rule may refer back to the original event or specify a procedure in force when the correction is made. Record the temporal trigger for each decision. Test the boundary by moving only one event across midnight.

Then consider a retrospective reinterpretation recorded in June. To reconstruct the May submission, preserve the interpretation available when it was prepared. To assess whether a correction is now required, apply the later determination according to its actual scope. Historical intelligibility and present action can coexist.

## 20.6 Seminar for the examiner

**1 · Retention.** An operator demonstrates automatic logging and produces an event from this morning. Name three claims about older records that this demonstration leaves open.

**2 · Coverage.** In the A–D example, the second B cancels the first and no replacement has been made. Assume for the exercise that both B and C still require a report. What is the current coverage?

**3 · A stable aggregate.** Two subsidiaries contributed equal amounts. Their classifications were exchanged. Design a check that detects the error without relying on the aggregate.

### Worked answers

**1.** The demonstration leaves open whether capture operated on the earlier date, whether the relevant stream fell under this operator’s control and whether records were retained and remain readable throughout the required interval. The appropriate retention rule is a further premise.

**2.** A and D remain covered. B has no current report under the assumed cancellation semantics. C never had one in the available history. Coverage is two of four, with different reasons for the two gaps. Keep the cancelled report in the event history where the applicable rules require it.

**3.** Reconcile each subsidiary identifier against the classification applicable at the reporting date, using the governing register and supporting decision. Compare the labelled contributions before adding them. A total is deliberately insensitive to the order of its summands. The examiner cares whose contribution each one was.

The bank can now say what its future graph must preserve. The final problem is moving to it while today’s firms continue to receive orders, issue corrections and answer customers.
