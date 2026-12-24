# Corne-ish Zen build checks

Run `sh scripts/check-pr.sh` using Ruby with Psych (tested on macOS Ruby 2.6.10). The explicit matrix must list both v2 boards exactly once. Reversing their order is valid. An empty matrix, a repeated half or a misspelled board must fail. Update the validator together with any move to a different board family or a different matrix format.

The PR workflow validates the matrix before calling the pinned ZMK v0.3 build workflow. Require **ZMK both halves** only after confirming the two UF2 builds. Check the actual board revision before flashing. The west manifest still follows v0.3, so record the resolved module SHAs with any firmware release. There is no custom keymap here to lint. Physical key placement and pairing need hardware verification.

Run `sh .githooks/pre-commit` to check the staged snapshot and scan staged changes with Gitleaks 8.30.1. Install with `brew install gitleaks`. With no existing hook manager, use `git -c core.hooksPath=.githooks commit` for one commit. In a dedicated clone use `git config core.hooksPath .githooks` to enable both commit and merge hooks. That setting affects linked worktrees. If hooks already exist, chain these scripts in the existing manager instead of replacing it.
