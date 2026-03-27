# Fourmula.ai Deployment Guide

## What I've Prepared

A complete deployment package at:
```
/Users/arunav/.openclaw/workspace/deployments/fourmula-ai/
```

Includes:
- `index.html` — Original Webflow export (self-contained, works standalone)
- `.github/workflows/deploy.yml` — GitHub Actions workflow for auto-deploy
- `deploy.sh` — Helper script to initialize git and prepare for push
- `README.md` — Full documentation

## Quick Start (3 Steps)

### 1. Create GitHub Repository

Go to https://github.com/new and create a new repository:
- **Name:** `fourmula-ai` (or your preferred name)
- **Visibility:** Public or Private (Public for free hosting)
- ❌ **Do NOT** check "Add a README", ".gitignore", or license

### 2. Initialize & Push Locally

```bash
cd /Users/arunav/.openclaw/workspace/deployments/fourmula-ai
./deploy.sh
```

The script will:
- Initialize git (if not done)
- Make initial commit
- Show you the exact `git remote add` and `git push` commands to run

Copy-paste those commands into your terminal to push to GitHub.

### 3. Enable GitHub Pages

- Go to your new repo on GitHub
- **Settings → Pages** (in the left sidebar)
- **Source:** Select "GitHub Actions"
- The workflow will automatically run and deploy

## Alternative: Manual Push without Script

```bash
cd /Users/arunav/.openclaw/workspace/deployments/fourmula-ai
git init
git add .
git commit -m "Initial commit"
git remote add origin https://github.com/<your-username>/<repo-name>.git
git branch -M main
git push -u origin main
```

Then enable Pages as above.

## Your Live Site

After Pages is enabled and workflow completes (1-2 minutes), your site will be live at:

**Default:** `https://<your-username>.github.io/<repo-name>/`

**Custom Domain (optional):**
1. Add a `CNAME` file to the repo root containing: `yourdomain.com`
2. In your domain's DNS, set CNAME to `<your-username>.github.io`
3. In GitHub Pages settings, add your custom domain

## Updating the Site

- Edit `index.html` locally
- Commit and push to `main`
- GitHub Actions will auto-redeploy (about 1 minute)

## Notes

- The HTML is a Webflow export and is fully self-contained. All CSS is inlined; icons are base64-encoded.
- No custom domain? Just use the `github.io` URL.
- Need HTTPS? GitHub Pages provides it automatically.
- Want to use your own domain? Add DNS CNAME record and a `CNAME` file.

## Troubleshooting

**GitHub Pages not appearing?**
- Check Settings → Pages → Build status (should be "built")
- Ensure workflow file is in `.github/workflows/deploy.yml` on the `main` branch
- Wait up to 2 minutes after first push

**404 on custom domain?**
- DNS can take up to 24 hours to propagate
- Ensure CNAME record points to `<username>.github.io`
- Verify `CNAME` file exists in repo root

**Want to use a different branch?**
- Edit `deploy.yml` to change `on.push.branches`
- Or change Pages source in settings

---

Need help? Check the `README.md` in the deployment folder.
