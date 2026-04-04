# Playwright MCP + Rails

The companion repo for the YouTube video: **"Playwright MCP + Rails: The First Step-by-Step Guide"**

<!-- TODO: add YouTube URL -->
<!-- Watch the video: https://youtube.com/... -->

This is a Rails 8 app built to demonstrate [Playwright MCP](https://github.com/microsoft/playwright-mcp) with Claude Code. Instead of writing test scripts or browser automation code, you describe what you want in plain English and Claude controls the browser for you — navigating pages, filling forms, clicking buttons, and taking screenshots.

## Quick start

```bash
git clone https://github.com/YOUR_USERNAME/rails-mcp-playwright
cd rails-mcp-playwright
bundle install
bin/rails db:setup
bin/rails server
```

Open http://localhost:3000 — you'll see a Posts index with 3 seeded posts ready to interact with.

## How the MCP config works

This repo includes `.claude/settings.json`, which Claude Code reads automatically when you open the project directory. It registers `@playwright/mcp` as an MCP server, making browser control tools available inside Claude Code with no additional setup.

**Requires Node.js 18+** — npx downloads `@playwright/mcp` on first use.

Verify it's working by running `/mcp` inside Claude Code. You should see `playwright` listed.

## Try it

Start the Rails server, open Claude Code in this directory, and try:

```
Navigate to http://localhost:3000 and take a screenshot.
```

```
Create a new post with title "Hello from Playwright MCP" and body "Created by Claude."
```

## Get the free setup guide

Want a PDF checklist + 20 example prompts for using Playwright MCP with Rails?

<!-- TODO: add ConvertKit/Beehiiv URL -->
<!-- [Download free →](https://your-email-capture-url.com) -->

## License

MIT
