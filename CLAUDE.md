# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is a Hugo static site for "RACK & PINECONE" (rack.and.pinecone.website), a simple website based in Boise, ID.

## Commands

### Development
```bash
hugo server           # Start dev server with live reload
hugo server -D        # Include draft content
```

### Build & Deploy
```bash
hugo --minify                                                                    # Build site to public/
rsync -avz --delete public/ eric@68.183.63.41:/var/www/rack.and.pinecone.website/  # Deploy to server
```

## Architecture

### Theme Structure
The site uses a custom `pinecone` theme (not the hermit-v2 submodule). Key files:

- `themes/pinecone/layouts/baseof.html` - Base template with head, main block, footer
- `themes/pinecone/layouts/home.html` - Homepage template (renders `.Content`)
- `themes/pinecone/layouts/_partials/` - Head and footer partials
- `themes/pinecone/layouts/shortcodes/` - Custom shortcodes (e.g., `logotext`)
- `themes/pinecone/assets/css/main.css` - Site styling with MgOpenModerna fonts

### Content
Content lives in `content/` as Markdown files. The site uses Hugo's standard content organization.

### Configuration
`hugo.toml` sets the theme to `pinecone` and configures site params like `homeSubtitle`.
