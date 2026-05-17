# Background Research — ATFD

## Field / Subfield

LLM agent evaluation — specifically, meta-evaluation of monitoring and failure-detection tooling for agent trajectories. Intersection of: (1) agentic failure taxonomy research, (2) agent trajectory benchmarking, (3) LLM observability/evaluation platform engineering.

## Direct Competitors

| Paper | Year | Key Contribution | Cited? |
|-------|------|-----------------|--------|
| TRAIL (Deshpande et al.) | 2025 | 148 traces, 841 errors, benchmarks LLM debugging capability | Yes |
| TrajAD/TrajBench (Liu et al.) | 2026 | Trained anomaly detector, perturb-and-complete | Yes |
| Pathak et al. | 2025 | 4,275 trajectories, XGBoost 98% accuracy, claims "first systematic study" | Yes |
| AgentRx (Barke et al.) | 2026 | 115 failed trajectories, root-cause diagnosis | Yes |
| AgentCompass | 2025 | Claims "first evaluation framework for post-deployment monitoring" | Yes |
| MAST (Cemri et al.) | 2025 | 14-failure-mode taxonomy, κ=0.88, 1,600+ traces | Yes |
| **Trajectory Guard** | **2026** | **F1 0.88–0.94, 32ms latency, Siamese RNN autoencoder** | **NO** |
| **AgentProp-Bench** | **2026** | **Judge reliability: substring κ=0.049 vs LLM ensemble κ=0.432** | **NO** |
| **ReliabilityBench** | **2025** | **Chaos-engineering stress testing for agents** | **NO** |

## Novelty Assessment

ATFD's claim: first benchmark to evaluate *heterogeneous monitoring tools* (heuristics + platforms + LLM judges) on same corpus with cost/configuration as first-class metrics.

- **Defensible**: No prior work does this exact comparison across tool types.
- **Narrow**: AgentCompass and Pathak et al. make overlapping "first" claims.
- **Requires scoping**: Abstract's "no existing benchmark" is literally false given AgentCompass.

## Key Context for Reviewers

- MAST κ=0.88 vs ATFD's unreported κ is the most damaging comparison
- Trajectory Guard's F1 0.88–0.94 should be an evaluated system or explicitly excluded with rationale
- Quality degradation as novel category appears defensible (no academic paper formalizes it) but not validated
- LangSmith/Braintrust have richer capabilities than 4-rule configs suggest
