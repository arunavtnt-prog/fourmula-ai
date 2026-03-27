# Fourmula.ai — AI Product Generation Landing Page

Static landing page for Fourmula.ai, deployed via GitHub Pages.

## Deployment

### Option 1: Automatic (GitHub Actions)

1. Create a new GitHub repository (public or private)
2. Push this folder to the repo
3. Go to **Settings → Pages** in your GitHub repo
4. Set **Source** to "GitHub Actions"
5. The workflow will build and deploy automatically on push to `main`

### Option 2: Manual

1. Enable GitHub Pages in your repo settings
2. Set source to "main branch /docs folder" (or "root")
3. Copy `index.html` to your repo's root or docs folder
4. Access at: `https://<username>.github.io/<repo-name>/`

## Customization

- Edit `index.html` to update content
- Replace images by updating the `src` URLs (currently using Webflow CDN)
- For a custom domain, add a `CNAME` file with your domain in the repo root

## Notes

- Original design from Webflow export
- No build step required — pure static HTML/CSS
- All assets are embedded or use CDN links
