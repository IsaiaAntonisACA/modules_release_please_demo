# GitHub App Setup Guide for Release Please

Using a dedicated GitHub App allows Release Please to open Release PRs that can trigger other GitHub Actions workflows and bypass personal access token (PAT) security risks.

---

## 1. Register the GitHub App

1. Navigate to:
   - **Organization App**: `https://github.com/organizations/<YOUR_ORG>/settings/apps/new`
   - **Personal App**: `https://github.com/settings/apps/new`
2. Fill out the basic settings:
   - **GitHub App name**: `release-please-bot-<your-org-or-username>` (must be globally unique on GitHub)
   - **Homepage URL**: `https://github.com/googleapis/release-please-action`
   - **Webhook**: Uncheck **Active** (no webhook endpoint is needed for this workflow).

3. Set **Repository Permissions**:
   | Permission | Access | Why It Is Needed |
   |---|---|---|
   | **Contents** | **Read and write** | To commit changelog updates, version bumps, and git tags |
   | **Pull requests** | **Read and write** | To open and manage `autorelease: pending` release PRs |
   | **Issues** | **Read and write** | To label and link issues to releases |
   | **Metadata** | **Read-only** | Enabled by default |

4. Click **Create GitHub App**.

---

## 2. Generate a Private Key & Note App ID

1. On the app configuration page, copy the **App ID** (a number like `123456`).
2. Scroll down to **Private keys** and click **Generate a private key**.
3. A `.pem` file will download to your machine. Keep this file secure.

---

## 3. Install the App on your Repository

1. In the left sidebar of the GitHub App settings, click **Install App**.
2. Click **Install** next to your account or organization.
3. Select **Only select repositories** and pick `modules_release_please_demo` (or all repositories).
4. Click **Save / Install**.

---

## 4. Add Repository Secrets & Variables

In your repository (`modules_release_please_demo`), go to **Settings** > **Secrets and variables** > **Actions**:

1. Under **Variables** (tab):
   - Click **New repository variable**
   - Name: `RELEASE_BOT_APP_ID`
   - Value: `<Your App ID from Step 2>`

2. Under **Secrets** (tab):
   - Click **New repository secret**
   - Name: `RELEASE_BOT_PRIVATE_KEY`
   - Value: Paste the entire contents of the downloaded `.pem` file (including `-----BEGIN RSA PRIVATE KEY-----` and `-----END RSA PRIVATE KEY-----`).

---

## 5. Workflow Behavior

The workflow `.github/workflows/release-please.yml` dynamically checks if `vars.RELEASE_BOT_APP_ID` and `secrets.RELEASE_BOT_PRIVATE_KEY` exist:
- **If configured**: Generates a short-lived token (1 hour lifespan) via `actions/create-github-app-token@v1` and runs Release Please with it.
- **If not configured**: Gracefully falls back to `secrets.RELEASE_PLEASE_TOKEN` or `secrets.GITHUB_TOKEN`.
