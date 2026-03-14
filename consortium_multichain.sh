#!/usr/bin/env bash
# Consortium Multi-Chain Reasoning Experiment
# Runs deductive, inductive, and abductive reasoning in parallel, then synthesizes

set -e
QUERY="${1:-Why might a pelican have a large throat pouch?}"
OUTDIR="${2:-experiments/multichain_results}"
mkdir -p "$OUTDIR"

echo "🔬 Multi-Chain Reasoning Experiment"
echo "Query: $QUERY"
echo "========================================"

# Reasoning style prompts
DEDUCTIVE_PROMPT="Apply DEDUCTIVE reasoning. Start from established biological/physical principles and derive specific conclusions through logical steps. Use syllogistic structure where applicable. State your premises explicitly."

INDUCTIVE_PROMPT="Apply INDUCTIVE reasoning. Gather observations and derive general patterns. Use empirical approach - what can we observe and infer? Build from specific observations to broader generalizations."

ABDUCTIVE_PROMPT="Apply ABDUCTIVE reasoning. Find the most likely explanation for observations. Consider multiple competing hypotheses and evaluate which best explains the evidence. Think like a detective."

# Run three reasoning chains in parallel using spawn
echo "Launching parallel reasoning chains..."

# Create temp directory for results
mkdir -p "$OUTDIR/chains"

# Deductive chain
echo "📡 Running DEDUCTIVE chain..."
llm -m gemini-3.1-pro-zen -s "$DEDUCTIVE_PROMPT" "$QUERY" > "$OUTDIR/chains/deductive.txt" 2>&1 &
PID_D=$!

# Inductive chain  
echo "📡 Running INDUCTIVE chain..."
llm -m gpt-oss-120b-groq -s "$INDUCTIVE_PROMPT" "$QUERY" > "$OUTDIR/chains/inductive.txt" 2>&1 &
PID_I=$!

# Abductive chain
echo "📡 Running ABDUCTIVE chain..."
llm -m glm-4-free -s "$ABDUCTIVE_PROMPT" "$QUERY" > "$OUTDIR/chains/abductive.txt" 2>&1 &
PID_A=$!

# Wait for all chains
wait $PID_D $PID_I $PID_A
echo "✓ All reasoning chains complete"

# Display chain results
echo ""
echo "=== DEDUCTIVE CHAIN ==="
cat "$OUTDIR/chains/deductive.txt" | head -20
echo ""
echo "=== INDUCTIVE CHAIN ==="
cat "$OUTDIR/chains/inductive.txt" | head -20
echo ""
echo "=== ABDUCTIVE CHAIN ==="
cat "$OUTDIR/chains/abductive.txt" | head -20

# Synthesis
echo ""
echo "🧠 Running SYNTHESIS..."
SYNTHESIS_PROMPT="You are a meta-reasoner synthesizing three different reasoning approaches.

DEDUCTIVE reasoning (principles → conclusions):
$(cat "$OUTDIR/chains/deductive.txt")

INDUCTIVE reasoning (observations → patterns):
$(cat "$OUTDIR/chains/inductive.txt")

ABDUCTIVE reasoning (evidence → best explanation):
$(cat "$OUTDIR/chains/abductive.txt")

Synthesize these three perspectives into a comprehensive answer. Identify:
1. Where the approaches agree (convergent insights)
2. Unique contributions from each approach
3. The most robust conclusion supported by all three
4. Any contradictions and how to resolve them"

llm -m openrouter/openrouter/healer-alpha -s "$SYNTHESIS_PROMPT" "Original query: $QUERY" > "$OUTDIR/synthesis.txt" 2>&1

echo ""
echo "=== SYNTHESIS ==="
cat "$OUTDIR/synthesis.txt"

echo ""
echo "✓ Complete. Results saved to $OUTDIR/"
