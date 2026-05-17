# NeurIPS Reproducibility Checklist

When the venue is `neurips`, every reviewer (especially `reviewer-methods`) should check the paper against this list and flag missing items. A paper missing many of these is not automatically rejected, but the absences should be noted as weaknesses.

## Claims and Contributions

- [ ] The abstract and introduction make claims that are concrete and falsifiable.
- [ ] The scope and limitations of the claims are stated.
- [ ] All theoretical claims have proofs or clear references.

## Methods

- [ ] All algorithmic novelties are described with enough detail to reimplement.
- [ ] Hyperparameters are stated explicitly (values, ranges, selection procedure).
- [ ] All architectural decisions are described (layer sizes, activations, initializations).
- [ ] Pre-processing of data is described.
- [ ] Training procedure is described (optimizer, learning rate, schedule, batch size, total compute).

## Experiments

- [ ] All datasets are named and citations provided.
- [ ] Data splits are described (train/val/test, with sizes).
- [ ] All baselines are described, including hyperparameters and whether they were tuned.
- [ ] Compute resources are stated (GPU type, hours, memory).
- [ ] Random seeds are mentioned; results are averaged over multiple seeds where applicable.
- [ ] Variance is reported (std, CI, or quartiles).
- [ ] Failure modes are characterized.

## Code and Data

- [ ] Code is available (URL given, or stated as forthcoming).
- [ ] Trained models are available (or stated as forthcoming).
- [ ] Datasets are available, or — if proprietary — substitutes are described.

## Ethical Concerns

- [ ] Data sourcing is described (consent, license, provenance).
- [ ] Human subjects research has IRB approval statement.
- [ ] Foreseeable harms are discussed.
- [ ] If the work has dual-use concerns, they are addressed.

## Format for review output

When a reviewer applies this checklist, they include a short subsection in their review:

```
## NeurIPS Reproducibility Checklist
- Claims and Contributions: <pass / partial / fail> — <notes>
- Methods: <pass / partial / fail> — <notes>
- Experiments: <pass / partial / fail> — <notes>
- Code and Data: <pass / partial / fail> — <notes>
- Ethical Concerns: <pass / partial / fail> — <notes>
```

The handling editor consolidates these into the decision letter.
