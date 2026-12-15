# AWS Terraform Modules with Release Please

A monorepo of reusable AWS Terraform modules automated with [Google's Release Please](https://github.com/googleapis/release-please) for semantic versioning, changelog generation, and GitHub releases.

---

## Conventional Commits Cheat Sheet

Release Please parses your commit messages (or PR titles when using Squash & Merge) to determine the next Semantic Version (SemVer):

| Commit Prefix | SemVer Type | Example Version Bump | Description |
|---|---|---|---|
| `fix(...)` | **PATCH** | `0.1.0` $\rightarrow$ `0.1.1` | Bug fixes, backward-compatible fixes |
| `feat(...)` | **MINOR** | `0.1.0` $\rightarrow$ `0.2.0` | New feature, backward-compatible changes |
| `feat(...)!` or `BREAKING CHANGE:` | **MAJOR** | `0.1.0` $\rightarrow$ `1.0.0` | Breaking changes, renamed inputs/outputs |
| `chore:`, `docs:`, `ci:`, `test:` | *None* | *No release* | Maintenance tasks; does not trigger releases |

---

## Monorepo Scoping

Because each module in `modules/` is released independently, commits should specify the module scope:

```bash
# Bumps modules/s3-bucket (minor)
feat(s3-bucket): add cors configuration support

# Bumps modules/vpc (breaking / major)
feat(vpc)!: rename vpc_cidr variable to cidr_block

# Bumps modules/iam-role (patch)
fix(iam-role): validate max_session_duration range
```

> **Note**: Release Please also cross-references the file paths changed in the commit. Modifying files under `modules/vpc/` will only increment the version and changelog for `modules/vpc`.

---

## How the Release Process Works

Release Please operates in a two-phase lifecycle:

```mermaid
flowchart LR
    A["1. Feature PR Merged"] --> B["2. Release Please Opens / Updates Release PR"]
    B --> C["3. Review & Merge Release PR"]
    C --> D["4. Git Tag & GitHub Release Created"]
```

1. **Feature PR Merged**: When feature commits land on the target branch, the GitHub Actions workflow runs.
2. **Release PR Generated**: Release Please opens (or amends) a dedicated pull request labeled `autorelease: pending`. This PR updates `.release-please-manifest.json` and prepends the new section to `CHANGELOG.md`.
3. **Merge Release PR**: A team member reviews and merges the release PR.
4. **Official Release**: Release Please detects the merged release PR, creates the Git tag (e.g. `vpc-v1.0.0`), and publishes the GitHub Release notes.

---

## Consuming Modules in Terraform

Consumers can pin to individual module tags using Git source references:

```hcl
module "vpc" {
  source = "github.com/IsaiaAntonisACA/modules_release_please_demo//modules/vpc?ref=vpc-v1.0.0"

  vpc_name             = "my-app-vpc"
  cidr_block           = "10.0.0.0/16"
  availability_zones   = ["us-east-1a", "us-east-1b"]
  public_subnet_cidrs  = ["10.0.1.0/24", "10.0.2.0/24"]
}
```

---

## Configuration Files

- **`release-please-config.json`**: Configures package paths and release strategy (`terraform-module`).
- **`.release-please-manifest.json`**: Tracks the current version of each module independently.
- **`.github/workflows/release-please.yml`**: GitHub Actions workflow that executes `googleapis/release-please-action@v4`.
