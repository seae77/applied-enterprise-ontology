# What a Git history establishes

“The fix went in on Friday.”

On Monday the shop sells another tray of eight as a single jar. The engineer produces the change, the reviewer produces the approval and the release manager produces Friday’s deployment record. All three are genuine. The checkout service is still using Thursday’s conversion.

Ask the engineer to finish the sentence. Went into which branch? Ask the release manager the same question. Which component, built from which source, went into which environment? Ask the customer which offer she accepted. A surprisingly small word, *in*, has been carrying most of the burden of proof.

## 15.1 The document, the act and the installation

A software rule can be written in a text file. The text is a specification in the sense of Chapter 3. A firm may give a particular edition force by an authorised decision. A running program can implement it correctly, implement it incorrectly or continue to implement an older edition.

| Question | Candidate evidence |
| --- | --- |
| What did the author propose? | Contents of a particular source tree |
| What did a reviewer assess? | Review tied to an exact revision and base |
| What did the organisation adopt? | Competent act under the procedure then in force |
| What did the builder consume? | Source and dependency identities in the build record |
| What served this customer? | Runtime identity and a trace of the relevant request |

The second question deserves particular care. A review might cover a patch relative to one base. The same patch applied after a change in units can have a different effect. Preserve what the reviewer was invited to assume.

The firm is free to define a procedure in which acceptance into a particular branch constitutes adoption. It must then specify who can cause that transition, under which checks and when the decision takes effect. A weekend merger can adopt rules intended for use on Monday morning. The two dates answer different questions.

## 15.2 Reading a commit

A Git commit refers to a tree, its parent history where applicable and metadata about the commit. A tree associates names and modes with objects. A branch name can move from one commit to another. The [Git glossary](https://git-scm.com/docs/gitglossary) and the manuals for [revision selection](https://git-scm.com/docs/git-rev-parse) and [object inspection](https://git-scm.com/docs/git-cat-file) describe how to examine those relationships.

Here is a reading exercise to perform in a disposable checkout of a project you are entitled to inspect. These commands read the current commit, the root tree and the commit’s stored description.

```sh
git rev-parse HEAD
git rev-parse "HEAD^{tree}"
git cat-file -p HEAD
git ls-tree HEAD
```

Two distinct commits can refer to the same tree. Imagine that a project records a decision in the message of an empty commit. The source files are identical to those of its parent. Conversely two deployments of one commit may differ because a build fetched different dependencies or configuration. Equality at one level must be carried across the next boundary by evidence.

A commit can name an author and a committer. The service account that moved a protected branch may be a third actor. The authority under which a release is made may belong to a fourth party. The attribution questions in Chapter 4 survive intact. A name in an author field is inadequate evidence of a particular person’s approval of a particular release.

## 15.3 The reference that stays behind

A release repository contains an entry for a second repository. Git calls this entry a **gitlink**. In the tree it has mode 160000 and identifies a commit in the nested project. The [submodule documentation](https://git-scm.com/docs/gitsubmodules) describes the relation between the superproject and the nested history.

Suppose the release tree names the converter at revision B. On Friday a fix enters revision C of the converter. Follow the arrow from the released tree. It still ends at B. A successful merge in the nested project tells us where the work became available. It says nothing about whether a particular release selected it.

![Thursday’s release selects converter B. Friday produces converter C. A later release selects C.](../images/pin.svg)

*Figure 15.1* A moving branch can advance while the earlier release continues to name exactly the same converter.

Try the following inspection where the nested path is named *converter*. The second command requires a populated nested checkout.

```sh
git ls-tree HEAD -- converter
git -C converter rev-parse HEAD
```

Compare the object identifier shown by the parent with the revision checked out locally. They can differ. In a build investigation the decisive question is which tree the actual builder consumed. A convenient developer checkout may have followed the newest branch for days.

### A small proof by construction

Construct two histories. In each, the converter branch ends at C and the website branch ends at W. In the first history release R binds W to B. In the second, release S binds W to C. Every observation of the two branch tips agrees across the histories. A request for one jar can produce different warehouse instructions. It follows that a test restricted to the two branch tips cannot establish the composition of the release.

The construction generalises to libraries selected by a lockfile, container images selected by a manifest and policies loaded from a separate catalogue. Identify the selector that the consumer actually follows.

## 15.4 When a history serves as a ledger

An institution may require a record that lets a later examiner reconstruct the sequence of authorised changes. Git provides useful objects for that record. It also permits references to move, private histories to be rewritten and unreachable objects eventually to disappear. An ordinary repository does not guarantee an append-only institutional history.

A practice that needs durable accountability can retain accepted identities and reviewed evidence through a separately controlled record, limit who can update the authoritative references and keep recoverable copies for the applicable period. The necessary strength depends on the use. A classroom exercise and a binding commercial instruction carry different consequences.

A local hook can give fast feedback about an invalid message or an accidental edit. Hooks have different execution contexts. A check installed on one author’s machine does not establish what every route to a shared repository enforces. The [Git hooks manual](https://git-scm.com/docs/githooks) distinguishes these events. For the purposes of adoption, inspect the boundary at which an approved change actually becomes operative.

### The evidence a release should carry out

A useful release record lets an operator leave the development environment and still answer the customer’s question. Record the selected component identities, the build that used them, the identity of the resulting artefact, the destination, the activation and a meaningful observation from that destination. A second reader should be able to follow the chain back without access to the original developer’s screen.

An artefact that displays its own revision is helpful. A request through the public route tests something further. A proxy could still return an earlier page while the application process correctly announces its new revision. Reproduce the relevant path with a harmless example such as a quotation for one jar. Avoid generating a live purchase solely to prove which conversion is visible.

## 15.5 Three release puzzles

**1 · Same tree.** Two commits refer to identical source trees. The later commit records an authorised adoption. What can an archive deduplicate? What must a history preserve?

**2 · Correct source, incorrect page.** The build selects C, the server identifies the new build and the public page still shows B’s behaviour. Give three locations to inspect before asking the converter author to change the formula.

**3 · Restoring a release.** A reversal reinstalls B on Tuesday. The fault in C had already generated ten incorrect offers. What does the restoration settle?

### Solutions

**1.** The file contents can be stored once with references from both commits. Retain the different occasions, parents and decision evidence. A content-only comparison cannot reconstruct when the committee acted or what population the decision covered.

**2.** Check the route to the serving instance, the edition held by any page or catalogue cache and the effective configuration or feature selection for this customer. Also establish that the product under inspection has the expected packaging. The same visible error can originate upstream in a mistaken unit.

**3.** A verified restoration establishes the selected software at a new time. The ten earlier offers remain part of the commercial history. Determine which were displayed, accepted or relayed to other channels and identify the remedy for each. Restoring software and withdrawing a commercial offer are separate acts.

The release record answers what went where. We still need a way to decide which proposed changes can enter that record under a standing grant. That is the subject of the next chapter.
