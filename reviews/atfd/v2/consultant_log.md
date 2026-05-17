# Consultant Log — ATFD v2 Revision Review

## Consultants invoked this round

### reviewer-domain invocations

1. **WebSearch** — query: "AgentCompass (arXiv:2509.14647) scope and whether it compares heterogeneous monitoring tool types"
   - Finding: AgentCompass is an LLM-based analysis framework evaluated on TRAIL; it does not compare heuristics vs. configured platforms vs. LLM judges as system types. ATFD's differentiation from AgentCompass on this axis is defensible, though the abstract's blanket "no benchmark" claim remains overclaimed.

2. **WebFetch** — query: "AgentProp-Bench (arXiv:2604.16706) scope"
   - Finding: AgentProp-Bench compares substring-based judging vs. three-LLM ensemble, not heterogeneous system types. ATFD's differentiation is defensible. The paper's failure to connect AgentProp-Bench's κ = 0.432 ensemble result to ATFD's own κ = 0.320 is a missed analytical opportunity.

3. **WebSearch** — query: "Fleiss' κ prevalence paradox"
   - Finding: The prevalence paradox explanation the authors invoke is real and documented. Standard remedy is to report both κ and raw agreement alongside prevalence indices (Byrt et al. bias index / PABAK), not to dismiss κ in favor of raw agreement alone. The paper reports raw agreement but not prevalence-adjusted indices.

### reviewer-methods invocations

None.

### reviewer-generalist invocations

None.

## Summary

Three consultant-equivalent queries by reviewer-domain, all confirming factual claims and providing nuance on statistical methodology. No statistics-consultant or visuals-consultant formally invoked. The statistical concerns (κ interpretation, Wilson CI calculation, McNemar application) were assessable from the paper's own reporting and standard psychometric literature.
