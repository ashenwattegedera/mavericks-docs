# Contributing to Mavericks

This guide defines the Git branching, commit, and Pull Request standards across all Mavericks repositories (`mavericks-docs`, `mavericks-core`, `mavericks-shell`, and future subsystem repositories).

## 1. Branching Model

- **`main`** — Stable milestone and release branch. Never commit directly to `main`; `develop` is merged into `main` at phase/release boundaries.
- **`develop`** — Active integration branch. All new features, fixes, and documentation updates land on `develop` via Pull Requests.
- **Short-lived topic branches** — Always branch from `develop`:
  - `feat/<topic>` — New features or enhancements
  - `fix/<topic>` — Bug fixes
  - `docs/<topic>` — Architecture, ADRs, roadmap, or protocol docs
  - `chore/<topic>` — Tooling, CI, refactoring, or dependency updates

## 2. Pull Request Workflow

1. Create a topic branch from an up-to-date `develop` branch.
2. Keep each PR focused on one cohesive deliverable.
3. Verify all checks pass locally before opening or updating a PR:
   - `mavericks-docs`: `./scripts/validate-docs.sh`
   - `mavericks-core`: `./scripts/test-all.sh` and `./scripts/lint-all.sh` (plus verifying zero GTK dependencies)
   - `mavericks-shell`: `cargo build --workspace`, `cargo test --workspace`, `cargo fmt --all -- --check`, `cargo clippy --workspace --all-targets -- -D warnings`
4. Open the PR against **`develop`** (`gh pr create --base develop`).
5. **Cross-repo dependencies:** When a PR in one repository (e.g., `mavericks-shell`) relies on changes in a sibling repository (e.g., `mavericks-core`), explicitly link the prerequisite sibling PR in the PR description and merge the prerequisite PR first.
6. Do not self-merge PRs that require maintainer review unless explicitly authorized.

## 3. Atomic Conventional Commits

Every commit must represent one logical, self-contained change that leaves the repository building and passing tests.

Format: `<type>(<scope>): <imperative summary>`

Common types:
- `feat` — New capability or component
- `fix` — Bug fix
- `docs` — Documentation, ADRs, protocol reports
- `refactor` — Code restructuring without behavior change
- `test` — Adding or updating tests
- `chore` — Build scripts, config, formatting

Examples:
- `feat(design): add desktop background gradient tokens and CSS`
- `feat(motion): add pointer-distance dock magnification falloff curve`
- `docs(protocols): record live Fedora 45 labwc probe and Phase 1 verification`
