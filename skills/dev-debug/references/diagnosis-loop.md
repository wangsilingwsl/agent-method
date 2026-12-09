# Diagnosis loop

## 1. Establish a red-capable signal

Create one repeatable command or observation that exercises the reported path and detects the exact symptom. Prefer, in order: an existing or new focused test, HTTP/CLI reproduction, headless browser check, captured input replay, minimal harness, stress/fuzz loop, bisection, or differential comparison.

Tighten it until it is as deterministic, fast, and unattended as practical. For flaky bugs, increase the reproduction rate and record the baseline rather than pretending one clean run is conclusive. If no safe signal can be built, list what was attempted and request the missing environment, redacted artifact, or authorization; do not guess.

## 2. Reproduce and minimize

Observe the signal fail on the user's symptom. Remove inputs, configuration, callers, data, or steps one at a time while preserving the failure. Keep enough integration context to reproduce the real bug; a smaller but different failure is not useful.

## 3. Rank falsifiable hypotheses

Generate several plausible causes when uncertainty is material. For each, state whether it implicates our code, integration, configuration or data, or the external component itself. Rank them by evidence and state a prediction that would distinguish each one. Share the ranking as a useful checkpoint, but continue with the best-supported order when the user is unavailable and the checks are safe.

## 4. Instrument selectively

Use one probe per prediction and change one variable at a time. Prefer debugger or REPL inspection, then narrowly targeted logs. Tag temporary instrumentation with a unique searchable marker. For performance regressions, measure a baseline and use profiling, query plans, or bisection instead of broad logging.

## 5. Confirm root cause and ownership

Before fixing, state the supported root cause, the evidence, and the fault domain: our code, integration, configuration or data, or an external component.

For external components, verify the observed behavior against official documentation, source, version differences, or a minimal isolation test. If ownership cannot be confirmed, stop at diagnosis and report the missing evidence; do not hide an unknown cause behind a compatibility patch.

## 6. Fix and lock down

When fixing is authorized, add a regression test at a public seam that reproduces the real pattern when such a seam exists. Observe it fail before the fix, apply the smallest correct change, observe it pass, and rerun the original reproduction. If no honest test seam exists, document that architectural limitation rather than adding a misleading test.

## 7. Clean up

Remove temporary logs, debug flags, fixtures, harnesses, and generated artifacts unless they are intentionally retained as a useful test or tool. Search for the instrumentation marker. State the supported root cause in the commit or PR/MR description when those actions are authorized.
