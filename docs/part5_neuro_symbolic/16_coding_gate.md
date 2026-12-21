# Deciding what a change authorises

The patch is one line long. It changes a conversion factor from 1 to 8. The reviewer recognises the number from yesterday’s incident and clicks approve. The patch passes every test. The warehouse still sends eight jars.

Read the expression around the number. It is the number of **sale units per tray** in one component and **trays per sale unit** in another. The same constant is right for one direction and wrong for its inverse. A policy based on the number of lines changed would find this an exceptionally small change. The warehouse would experience a large one.

This chapter builds a procedure for a limited grant. The firm permits routine publication of explanatory text by its documentation team. Changes to quantity conversions require a domain reviewer. Altering the authority to make either change needs a policy decision. These are invented rules for the exercise. A different firm can make different allocations of power.

## 16.1 What is being decided?

A **diff** describes differences between two selected states. A gate is a procedure for deciding whether an operation on the strength of those differences falls inside a grant. The same diff may be suitable for preview, unsuitable for a customer release and quite appropriate for discussion by a reviewer.

Begin with a question that has a verb. May this principal accept this candidate into the specified release branch under the adopted edition of the policy? A bare label *low risk* leaves the act and the principal implicit. It can easily be mistaken for permission to deploy.

Record the intended base and candidate, the actual composition to be released and the outcome requested. Inspect the change between the two relevant trees. The [Git diff manual](https://git-scm.com/docs/git-diff) explains the difference between comparing endpoints and comparing a branch with its common ancestor. These can describe different sets of changes after parallel development.

### An exercise in bases

At the common ancestor the system assumes a jar is the sale unit. A supplier branch changes an export to use trays. A storefront branch changes the customer-facing text to “one jar”. Compare each branch to the common ancestor. Both changes are understandable. Bring them together without a conversion and the offer becomes unreliable. The composed candidate deserves evidence of its own.

## 16.2 Classifying the effect

A filename gives the gate an initial clue. An explanatory document can be compiled into a rule table. A file ending in *test* can supply fixtures read by a live catalogue build. Conversely a large change to generated indexes can reflect one small editorial correction. Trace the path from the changed source to its consumer.

| Proposed difference | Consumer to inspect | Relevant decision |
| --- | --- | --- |
| Spelling in an unused example | Book rendering | Editorial grant may suffice |
| Number in a packing table | Order converter | Review unit and direction |
| Change to an expected test result | Evidence used for release | Explain why the old expectation ceased to apply |
| Addition to a permitted-action list | Authority checker | Obtain a policy decision |
| Updated nested revision | Release builder | Inspect the nested difference |

Treat several simultaneous changes by their combined effect. Seven permitted editorial changes do little to settle the eighth change to a grant. An unknown effect is a reason to seek the missing evidence or a competent decision about the affected operation. The rest of the work can remain available for inspection.

## 16.3 What a syntax tree sees

A program’s abstract syntax tree represents constructs such as calls, literals and multiplication without most of the incidental punctuation. To see what a checker could learn, run this small Python example.

```python
import ast

before = "def jars(n): return n * 1"
after = "def jars(n): return n * 8"

def factors(source):
    tree = ast.parse(source)
    return [ast.unparse(node) for node in ast.walk(tree)
            if isinstance(node, ast.BinOp)
            and isinstance(node.op, ast.Mult)]

print(factors(before))
print(factors(after))
```

The output shows `['n * 1']` and `['n * 8']`. The tree locates a changed arithmetic operation without depending on its spacing. Now replace the second expression by `n * pack_size` and change the value read from a catalogue. The syntax tree of the function can remain identical while its behaviour changes.

The [Python AST reference](https://docs.python.org/3/library/ast.html) is useful for interpreting these nodes. A detector for binary multiplication has a deliberately narrow claim. It will miss a conversion implemented as a lookup or supplied by a library. It can also find innocent multiplication in the layout of a printable label. Use what it identifies to choose the next question. Preserve a distinct outcome when parsing fails.

## 16.4 Evidence for a changed conversion

A reviewer asks the author for an example. The author supplies a tray of eight and shows that converting one tray gives eight jars. A good start. Now take the opposite direction. A customer orders one jar. A warehouse that can pick loose jars should receive a request for one jar. A warehouse that ships sealed trays only needs a policy for orders it cannot meet in that unit.

A narrow set of examples can reveal several confusions.

1. One tray of this article contains eight jars.
2. Two trays give sixteen jars.
3. One loose jar remains one jar where loose picking is permitted.
4. Another article has six jars to a tray.
5. The old edition of the first article had a different pack size.

The fourth example catches a hard-coded eight used across the catalogue. The fifth catches the use of today’s packing rule when reconstructing a historical order. The third is the customer’s complaint. Its presence has a different justification from the others. Even if the first, second, fourth and fifth pass, the customer might still receive the wrong quantity.

## 16.5 A decision that can be read later

A **receipt** records the decision and the facts to which it applies. It should answer more than whether a command ended successfully. Here is a compact teaching record. The short names stand for exact, retrievable identities in this exercise.

```yaml
decision: request_domain_review
operation: accept_release_candidate
base: tree_R
candidate: tree_S
policy: depot_policy_6
principal: catalogue_team
effect: unit_conversion
evidence:
  - quotation_for_one_jar
  - dispatch_for_two_trays
reason: conversion_outside_editorial_grant
```

The receipt can be accurate, complete and entirely useless as authority to accept the candidate. Its decision requests review. Suppose a reviewer later approves the conversion for the stated component. The eventual decision must identify that act and establish that the reviewed composition is still the one about to take effect.

The order of checks matters when evidence changes. If the candidate receives another commit, compare the actual inputs to the receipt. If a dependency moved without a change to the candidate’s source, ask whether the reviewed composition still exists. If a grant expires at noon, consult the rule governing time of exercise. A file labelled *approved* cannot answer these questions in the abstract.

### Determinism and time

A checker can be deterministic while its answers change from one hour to the next. The effective time, the rule edition, the proposed operation and the observations are inputs. If the checker consults a live service and stores only the final word, later repetition may yield a different result that cannot be explained.

Keep the input facts that mattered or references that preserve the same editions. For an independent examination reproduce the earlier decision under the earlier facts, then ask what would happen today. These are two legitimate enquiries. Mixing the new grant with the old evidence creates a third case that may never have existed.

## 16.6 Refusal, reconsideration and cost

The supervisor reviews thirty candidate changes. Twenty are ordinary prose. Six are packing changes. Four cannot be classified because the renderer also extracts a table from the edited document. A policy that routes the last ten to review creates ten review tasks. It would be misleading to say the procedure detected ten faulty changes. It detected six governed changes and four uncertainties.

Suppose the team documents exactly which region supplies the table and shows two of the four edits affect only surrounding text. The review queue falls to eight. The gain comes from a better account of the consumer. Lowering a threshold on the number of edited lines would have left the uncertainty untouched.

Observe the counterexample at the point of effect. A blocked packing change should leave the selected conversion unchanged. A permitted correction to a sentence should appear in the rendered book. Together these observations tell us whether the control protects the intended operation while leaving useful work possible.

### Replaying a decision after a change of base

A reviewer accepts the rule “multiply the requested number of trays by eight” for an export that starts with trays. Before the patch lands, a colleague changes the upstream message to carry jars. The multiplication remains a well-formed operation on an integer. The reviewer’s example input of two still gives sixteen in isolation.

Take the smallest input that separates the two histories. A buyer purchases one tray. In the old composition the message contains one tray and the reviewed conversion produces eight jars. In the new composition the upstream message already contains eight jars. The same conversion produces sixty-four. The reviewed line has not changed by a character.

A decision tied only to the changed line survives this alteration in meaning. A decision tied to the pair of input and output units has a reason to be reconsidered. On a new base the reviewer can ask whether the contract of the upstream message has changed, then rerun the example at the point where a sale enters the service. There is no need to reopen every spelling correction in the release.

Give the domain reviewer the actual message and proposed pick side by side. The tiny word *jar* often supplies more useful information than the successful execution of the complete test file.

## 16.7 Examination of a receipt

**1 · Permission to preview.** A receipt covers rendering a catalogue preview on an internal server. The identical artefact is about to be published. Which fields in the decision must be reconsidered?

**2 · The changing input.** A patch changes a table of factors read at startup. No executable file changes. A syntax-tree comparison reports no difference. Give a more relevant observation.

**3 · Evidence about evidence.** A contributor changes both the converter and the expected output from 1 to 8. All tests now pass. What independent question should the reviewer ask?

### Answers

**1.** Reconsider the operation, audience, destination and applicable grant. Check whether the public release has additional conditions. Identity of the artefact can let the firm reuse relevant evidence. It cannot broaden the act that was authorised.

**2.** Inspect the edition loaded by the running converter and request a quotation under an article with a changed factor. Check the quantity and its unit on both sides of the interface. Recreate the previous edition to distinguish a changed table from an unrelated defect.

**3.** Ask what the customer bought and what the warehouse must pick under the agreement in force. Obtain the answer from the offer, packing specification and warehouse practice. A changed expectation may correct a bad test. Agreement between two edits made from the same mistaken assumption would look exactly as reassuring.

Appendix C gives a small executable example of binding a decision to its inputs. The next chapter follows the jar through the entire commercial route, where the customer has no reason to care how many internal checks passed.
