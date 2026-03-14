# Multi-Chain Reasoning

A bash script that runs three reasoning approaches in parallel and synthesizes their insights.

## Overview

This experiment applies three distinct reasoning methodologies to the same query:

1. **Deductive** — Principles → Conclusions (syllogistic, top-down)
2. **Inductive** — Observations → Patterns (empirical, bottom-up)  
3. **Abductive** — Evidence → Best Explanation (detective, hypothesis-driven)

The synthesis phase identifies:
- Convergent insights (where approaches agree)
- Unique contributions from each approach
- The most robust conclusion
- Contradictions and their resolutions

## Requirements

- [llm](https://github.com/simonw/llm) CLI tool
- Multiple models configured (or modify the script to use your preferred models)

## Usage

```bash
# Default query
./consortium_multichain.sh

# Custom query
./consortium_multichain.sh "Why do birds migrate?"

# Custom output directory
./consortium_multichain.sh "What causes earthquakes?" ./my_results
```

## Example Output

```
🔬 Multi-Chain Reasoning Experiment
Query: Why might a pelican have a large throat pouch?
========================================

=== DEDUCTIVE CHAIN ===
[Principles of evolutionary adaptation...]

=== INDUCTIVE CHAIN ===
[Observations of pelican behavior...]

=== ABDUCTIVE CHAIN ===
[Best explanation for the pouch...]

=== SYNTHESIS ===
[Convergent insights, unique contributions, robust conclusions...]
```

## Extending

Add more reasoning chains:

```bash
ANALOGICAL_PROMPT="Apply ANALOGICAL reasoning. Find similar cases and transfer insights..."
llm -m your-model -s "$ANALOGICAL_PROMPT" "$QUERY" > "$OUTDIR/chains/analogical.txt" &
```

## License

MIT
