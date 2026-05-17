# Consultant Invocations — ATFD v1 Review

## Summary

6 citation-checker invocations by R2 (reviewer-domain). No statistics-consultant or visuals-consultant invocations.

## Invocations

### 1. Citation check: Trajectory Guard (arXiv:2601.00516)
- **Invoked by**: reviewer-domain
- **Query**: Does Trajectory Guard exist, what does it report, and is it cited by ATFD?
- **Finding**: Exists. Published January 2026. Siamese Recurrent Autoencoder for agent trajectory anomaly detection, F1 0.88–0.94, 32ms latency. **NOT cited by ATFD.** Directly competitive — a deployed detection system for the same task ATFD benchmarks.

### 2. Citation check: AgentProp-Bench (arXiv:2604.16706)
- **Invoked by**: reviewer-domain
- **Query**: Does AgentProp-Bench exist and is it relevant to ATFD?
- **Finding**: Exists. Published April 2026. 2,000-task benchmark comparing substring-based judging (κ=0.049) vs LLM ensemble judges (κ=0.432) with human-validated ground truth. **NOT cited by ATFD.** Directly relevant to ATFD's comparison of monitoring tool types and ground truth methodology.

### 3. Citation check: Pathak et al. (arXiv:2511.04032)
- **Invoked by**: reviewer-domain
- **Query**: Is Pathak et al. cited correctly and characterized accurately by ATFD?
- **Finding**: Cited correctly. 4,275-trajectory dataset, XGBoost 98% accuracy. Characterized accurately as a trained classifier approach. Claims "first systematic study of anomaly detection in Multi-Agentic AI systems" — novelty overlap with ATFD.

### 4. Citation check: MAST (Cemri et al., NeurIPS 2025)
- **Invoked by**: reviewer-domain
- **Query**: What is MAST's inter-annotator agreement and how does it compare to ATFD?
- **Finding**: MAST reports κ=0.88 on 14-category taxonomy validated on 1,600+ real traces. ATFD introduces a 24-subcategory taxonomy with no reported inter-annotator agreement. The gap is the most important missing experiment in the paper.

### 5. Citation check: AgentCompass (arXiv:2509.14647)
- **Invoked by**: reviewer-domain
- **Query**: Does AgentCompass claim to be "first" and how does ATFD engage with it?
- **Finding**: AgentCompass claims "the first evaluation framework designed specifically for post-deployment monitoring and debugging of agentic workflows." ATFD cites it as Anonymous (2025) and differentiates on heterogeneous system comparison and cost metrics. Characterization appears fair, but ATFD's "no existing benchmark" abstract claim requires scoping.

### 6. Citation check: ReliabilityBench (arXiv:2601.06112)
- **Invoked by**: reviewer-domain
- **Query**: Is ReliabilityBench relevant and cited?
- **Finding**: Chaos-engineering-style agent reliability benchmark, January 2026. NOT cited by ATFD. Adjacent but distinguishable — measures agent reliability under stress, not monitoring tool accuracy. Omission less critical than Trajectory Guard and AgentProp-Bench.
