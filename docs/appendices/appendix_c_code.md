# An executable settlement exercise

Run these four listings in order in a single Python 3.11 or later session. They use the standard library and local values only. They model three decisions from the book. The first two listings share an event register. The third examines divisible capacity. The fourth examines the scope of a decision.

The receiving office has already checked the article, condition, custody, deadline and the authority of the observer. It has resolved the identity of individual cartons. We take those conclusions as inputs. A string such as *dock* is a convenient classroom name for an established source. Checking that string against another string would offer no assurance about the origin of an arbitrary incoming message.

### Before running the program

Use a sheet of paper to predict what should happen to each candidate. The unit numbers stand for individual cartons. A range includes both ends in the table.

| Candidate | Order | Unit numbers | Question |
| --- | --- | --- | --- |
| First | 73 | 1 through 38 | Can these enter an empty register? |
| Copy of first | 73 | 1 through 38 | Has anything new arrived? |
| Other | 74 | 41 and 42 | Are they ours to credit? |
| Overlap | 73 | 38 and 39 | Which earlier record matters? |
| Last | 73 | 39 and 40 | How many remain due afterwards? |

Trace the identity of unit 39 with particular care. It occurs in a reading that will be questioned before it is offered again in a clean reading. A refusal that partially mutates the register can prevent the final handover from receiving the credit it deserves.

## C.1 Distinct events and distinct units

```python
from dataclasses import dataclass

@dataclass(frozen=True)
class Reading:
    event: str
    order: str
    source: str
    units: frozenset

def assess(reading, order, receiver, credits):
    if reading.order != order:
        return "wrong order", credits
    if reading.source != receiver:
        return "check source", credits
    if not reading.units:
        return "no units", credits
    if reading.event in credits:
        old = credits[reading.event]
        if old == reading:
            return "repeat", credits
        return "conflict", credits
    used = set()
    for old in credits.values():
        used.update(old.units)
    if used & reading.units:
        return "overlap", credits
    return "credited", {**credits, reading.event: reading}
```

The incoming reading groups a set of already identified units by event. The register used here covers one order. Every accepted event retains the whole reading so that an inconsistent resubmission can be distinguished from an exact repeat.

Why check for a repeated event before looking for overlapping units? A second copy of an accepted reading necessarily mentions the same units. Calling it a new conflict would make ordinary retries look like disputes. Conversely a new event number with an old carton is precisely the case that event deduplication misses.

## C.2 The two deliveries

```python
first = Reading("e1", "73", "dock", frozenset(range(1, 39)))
last = Reading("e2", "73", "dock", frozenset({39, 40}))
overlap = Reading("e3", "73", "dock", frozenset({38, 39}))
other = Reading("e4", "74", "dock", frozenset({41, 42}))

ledger = {}
for r in [first, first, other, overlap, last]:
    result, ledger = assess(r, "73", "dock", ledger)
    total = sum(len(x.units) for x in ledger.values())
    print(result, total)
```

The upper bound of Python’s `range` is excluded. The first reading therefore contains units 1 through 38. The second contains 39 and 40. The attempted overlap contains a previously credited unit and one as yet uncredited unit.

```text
credited 38
repeat 38
wrong order 38
overlap 38
credited 40
```

This policy withholds the entire conflicting reading. It could instead distinguish an undisputed portion after investigation. The example withholds the one potentially new unit to avoid deciding which part of a disputed reading the observer intended to credit. The final independent event accounts for both new units.

### Change one input

Give the last handover the identifier `e1` while keeping its two units. The register returns *conflict* and remains at 38. Give it the original identifier `e2` and change its source to *dispatch*. The outcome becomes *check source*. Neither result establishes that the goods failed to arrive.

Two orders with distinct registers can still try to use the same physical unit. A real allocation service needs a shared ownership or capacity boundary across every order competing for the same stock. The dictionary above demonstrates one local argument. It provides no inter-process exclusion or durable storage.

## C.3 Capacity consumed by allocation

Represent an amount in integer minor units in an agreed currency. The function rejects non-integral requests, including Boolean values. A request above the current balance receives a distinct answer and leaves the balance unchanged.

```python
def allocate(remaining, requested):
    if type(remaining) is not int or remaining < 0:
        raise ValueError("invalid balance")
    if type(requested) is not int or requested <= 0:
        raise ValueError("positive integer required")
    if requested > remaining:
        return "insufficient", remaining
    return "applied", remaining - requested

balance = 500
for amount in [300, 300, 200]:
    result, balance = allocate(balance, amount)
    print(result, balance)
```

```text
applied 200
insufficient 200
applied 0
```

After each line add the accepted amounts to the remaining balance. The sum stays at 500. Try asking for 201 instead of 200 at the last step. The new final balance is 200. A caller who sees a nonzero balance must still ask whose money it is and what claims may receive it.

Run two independent calls with the original balance of 500 and a request for 300 in each. Both calls accept. The function has proved nothing about concurrent writes. Chapter 9 shows where the current balance and the allocation record have to be coordinated.

## C.4 Binding a receipt to a proposal

An independent authority issued a decision about previewing a particular candidate. The writer now needs to know whether that decision covers the current proposal. Equality of all required fields is a small, testable part of the answer.

```python
@dataclass(frozen=True)
class Proposal:
    base: str
    candidate: str
    policy: str
    operation: str
    principal: str

@dataclass(frozen=True)
class Receipt:
    proposal: Proposal
    decision: str

def covers(receipt, current):
    return (receipt.decision == "authorised"
            and receipt.proposal == current)

p = Proposal("R", "S", "6", "preview", "editor")
q = Proposal("R", "S", "6", "publish", "editor")
v = Proposal("R", "S", "7", "preview", "editor")
receipt = Receipt(p, "authorised")
print(covers(receipt, p), covers(receipt, q),
      covers(receipt, v))
```

The output is `True False False`. The second proposal changes the operation. The third changes the policy. Alter only the decision to *request review* and even the first comparison returns false.

The example assumes an authentic, applicable decision and trustworthy identities. It omits the issuer’s competence, expiry, revocation, environmental checks and any limit on repeated use. In a live service the proposer cannot be the authority that invents its own receipt. An implementation must also bind any inputs, such as the packaging edition, that can change the effect of the operation.

## C.5 A counterexample to take away

Imagine that the first reading names cartons 1 through 38 and the second names cartons 39 and 40. A labelling fault has nevertheless given the same physical carton both names 38 and 39. Every check in the first two listings succeeds. How many distinct cartons have been established?

If all other assignments are correct, there are 39. The set intersection operates on names after resolution. It cannot validate the resolution itself. To repair the case, recover the dated assignment history, establish the shared referent, preserve the earlier judgement and reassess the affected allocations. Adding more event identifiers cannot rectify a mistake about the identity of a carton.
