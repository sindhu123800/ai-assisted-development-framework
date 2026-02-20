
# AI Guidelines (Copilot / Claude / other LLMs)

These guidelines maximize signal for AI tools while keeping humans in control.

## Responsible use
- Treat AI output as *drafts*, not ground truth. Always review.
- Prefer prompting for **tests first**, then code.
- Record AI involvement in PRs and Issues.

## Prompt patterns
- **Scaffold**: "Generate a minimal implementation for X with unit tests using Y framework; follow repo conventions; avoid external services."
- **Refactor**: "Refactor this module to isolate side‑effects; preserve behavior; add tests for edge cases A/B/C."
- **Explain**: "Summarize the design of this component and list risks or missing tests."

## Tagging AI‑generated code
Add a short header comment when substantial blocks are AI‑generated:
```
// AI‑generated draft (reviewed): Copilot 2026‑02‑20, prompt: "implement vector store adapter"
```

## Evaluation (for AI logic)
- Add or update **AI evaluation tests** (accuracy, latency, cost) when changing models/prompts.
- Document datasets, metrics, and acceptance thresholds in PRs.

## Security & privacy
- Do not paste secrets or proprietary data into prompts.
- Prefer local context (code, docs) over external examples.
- Redact PII in logs and examples.
