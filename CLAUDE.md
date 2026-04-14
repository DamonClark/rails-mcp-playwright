# Playwright MCP + Rails Demo

A Rails 8 app built to demonstrate Playwright MCP with Claude Code — letting Claude autonomously control a browser to navigate, fill forms, and interact with a live Rails application.

## Prerequisites

- Ruby 3.4+ (`ruby -v`)
- Node.js 18+ (`node -v`) — required for npx to run `@playwright/mcp`
- [Claude Code](https://claude.ai/code) installed (`claude -v`)

## Setup

```bash
bundle install
bin/rails db:setup
```

`db:setup` creates the database, runs migrations, and seeds 3 sample posts.

## Start the app

```bash
bin/rails server
```

App runs at http://localhost:3000.

## How Playwright MCP is configured

`.mcp.json` in the project root is automatically read by Claude Code when you open this project directory. It registers `@playwright/mcp` as an MCP server, so Playwright browser tools are available immediately — no manual setup required.

When Claude Code detects `.mcp.json` for the first time, it will prompt you to approve the server. Accept the prompt to enable it.

`mcp-config.json` in the project root is a reference copy of the same config (useful for other MCP-compatible clients or documentation purposes).

On first use, npx will download `@playwright/mcp` — Node.js 18+ must be installed.

You can verify the server is loaded by running `/mcp` inside Claude Code — you should see `playwright` listed.

## Example prompts to try

Once the Rails server is running, open Claude Code in this directory and try these:

```
Navigate to http://localhost:3000 and take a screenshot of the posts index page.
```

```
Create a new post with title "Hello from Playwright MCP" and body "This post was created by Claude using browser automation."
```

```
Find the first post on the index page and edit its title to "Updated by Claude".
```

```
Delete the second post from the list.
```

```
Navigate through all the posts and give me a summary of what's on the page.
```
