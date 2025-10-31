# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is Andre's personal blog and landing page built with MkDocs and Material theme. The site features blog posts deployable to GitHub Pages.

## Commands

### Development
```bash
# Start development server with live reload
mkdocs serve

# Development server on custom port
mkdocs serve -a localhost:8001
```

### Build & Deploy
```bash
# Build static site to site/ directory
mkdocs build

# Deploy to GitHub Pages (gh-pages branch)
mkdocs gh-deploy

# Force push deployment
mkdocs gh-deploy --force
```

## Architecture

### Tech Stack
- **Static Site Generator**: MkDocs
- **Theme**: Material for MkDocs
- **Hosting**: GitHub Pages (gh-pages branch)
- **Content Format**: Markdown with YAML front matter

### Project Structure
```
docs/                     # All content files
├── blog/                # Blog system
│   ├── posts/          # Blog posts (YYYY-MM-DD-title.md format)
│   ├── assets/         # Shared images and resources
│   └── index.md        # Blog landing page
├── index.md            # Homepage content
└── style.css           # Custom CSS overrides

mkdocs.yml              # Main configuration
```

### Blog Post Structure
Posts require specific front matter:
```yaml
---
title: Post Title
date:
  created: YYYY-MM-DD
categories:
  - Category Name
excerpt: Brief description for the post excerpt
---
```

Posts must include `<!-- more -->` to mark the excerpt boundary.

### Key Configuration (mkdocs.yml)

**Plugins Enabled:**
- `blog`: Handles blog functionality with date-based URLs
- `search`: Site-wide search

**Blog Configuration:**
- Posts per page: 10 (default)
- URL format: `YYYY/MM/DD/{slug}/`
- Archives enabled with yearly views
- Categories and pagination enabled

### Development Notes

- All blog images should be placed in `docs/blog/assets/` and referenced relatively
- Site builds to `site/` directory (should be gitignored)
- Custom styling in `docs/style.css`
- Navigation defined in mkdocs.yml

### Asset Management
- Images: Store in `docs/blog/assets/` with descriptive names
- Use relative paths in Markdown: `![Alt text](../assets/image.png)`
- Optimize images before committing (prefer WebP/PNG for diagrams, JPEG for photos)

## Deployment

The site is deployed to GitHub Pages using the `gh-pages` branch. Use `mkdocs gh-deploy` to build and deploy in one command.
