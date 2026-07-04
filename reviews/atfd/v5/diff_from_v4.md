# REVISION DIFF: v4 → v5

## High-level summary

Substantial revision addressing every primary statistical and framing concern raised across virtual review rounds v2–v4. Abstract materially rewritten to remove "validates taxonomy reproducibility" overclaim and add new IAA proxy study results (κ = 0.769 / 0.764 / 0.608). §7 (Ground Truth Validation) significantly restructured with conditioned-subsample disclosure and upgraded LLM-proxy IAA study. Paper shrank from 22 to 19 pages through aggressive restructuring. Author's Changelog section added. No new experimental data collected; all evaluation matrix numbers unchanged. IAA improvement from prompt engineering + Gemini model upgrade.

---

## Section-level changes

### Added
- §9.6 Analysis — absorbs former §10.1 content
- §9.7 Configuration Effort and Domain Calibration — absorbs former §10.2
- §9.8 Limitations — expanded from 6 to 8 items, adds "Vendor CLI interfaces" and "IAA non-independence" (ISS-037 response)
- Author's Changelog (v4 → v5) — 7 bullet points mapping to ISS-036–041
- Appendices B–G (new stubs and restructured content from former §10)
- Appendix E: LLM-Proxy IAA study with sample composition table

### Removed
- §2 five-subsection Related Work → compressed to 3 bold-headed paragraphs (~60-65% prose cut)
- §10 Analysis as standalone section → folded into §9.6-9.8
- §10.5 Limitations standalone → merged into §9.8
- ~14 references removed with compressed Related Work

### Modified
- **Abstract**: Completely rewritten. "Validates taxonomy reproducibility" removed. New IAA results: binary κ=0.769, outcome κ=0.764, category κ=0.608. GPT-5 comparison with CLI framing. Real-domain CA=0.093 added.
- **§1 Introduction**: Contribution 4 rewritten — protocol now described as executed (Fleiss' κ=0.557, binary κ=0.320 as prevalence artifact).
- **§5 Metrics**: McNemar framing changed to CLI comparison. DR/FPR severity threshold asymmetry made explicit.
- **§6 Datasets**: Data correction note expanded. Toolathlon pass 30→28, fail 70→72.
- **§7 Ground Truth Validation**: Significantly rewritten. Conditioned-subsample note added. LLM-proxy IAA upgraded (Gemini 3.1 Flash Lite → 2.5 Flash, structured prompts, category κ 0.229→0.608). Circularity disclosure expanded.
- **§8 Evaluated Systems**: "Vendor CLI interfaces" paragraph added. Claude described as "Claude Code CLI" not "Anthropic API." 7 systems (was 6).
- **§9.2**: Domain difficulty ordering qualified as "DR-based; FPR would produce different rankings."
- **§9.4**: McNemar reframed as "Claude Code CLI outperforms Codex CLI."
- **§10 Conclusion**: Renumbered from §11. CA claim changed to "drops from 0.545 to 0.093 on real data."

### Unchanged
- §4 Task Definition, Table 1 (Taxonomy), Table 9 (expanded synthetic results)
- Figure 1 values (caption updated), Figure 2
- Appendix A (Example Trajectory), Appendix H (Judge Prompt Template)

---

## Figures
- Figure 1: Values unchanged. Caption updated — removed "will be regenerated" note, added FPR overlay framing and GPT-5 domain scope note.
- Figure 2: Unchanged.

---

## Tables
- Table 2: Toolathlon pass 30→28, fail 70→72. Totals adjusted.
- Table 3 (v5): Claude Sonnet 4 description "Anthropic API" → "Claude Code CLI."
- Table 4 (v5): 7 systems (GPT-5 rows added). Claude retail DR 100%→77.3% (n=20→100), airline 40%→66.7%.
- Table 5 (v5): GPT-5 cost ~$0.23 at list pricing. Claude N evaluated 390→460.
- Table 8 (v5, Appendix E): GPT-5 rows added. Real-domain CA entries added.
- New: Appendix E per-annotator outcome distribution table.

---

## References
- ~14 removed (compressed Related Work: AgentBench, GAIA, ToolLLM, G-Eval, AGENTSAFE, AgentLeak, etc.)
- 0 net-new references added

---

## Key claim language shifts

1. **ISS-036**: "validates taxonomy reproducibility" → removed entirely. Replaced with accurate three-κ reporting.
2. **ISS-038**: Fleiss' κ=0.557 → conditioned-subsample note added disclosing 6 excluded trajectories.
3. **ISS-037**: Non-independence → three axes disclosed in §9.8 item 8.
4. **ISS-039**: "Claude outperforms GPT-5" → "Claude Code CLI outperforms Codex CLI."
5. **ISS-041**: Domain difficulty ordering → qualified as "DR-based."
6. **New**: Category κ 0.229→0.608 with structured prompts (abstract headline claim).
7. **New**: Real-domain CA=0.093 in abstract (honest self-critique).

---

## Quantitative changes
- Page count: 22 → 19 (-14%)
- Main body: ~15 pages → ~9 pages
- Section count: 11 → 10
- Appendix count: 2 → 8
- Reference count: ~43 → ~29
- Systems evaluated: 6 → 7 (GPT-5 fully integrated)
