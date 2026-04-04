# Video Script: Playwright MCP + Rails: The First Step-by-Step Guide

**Target length:** ~18-20 minutes  
**Audience:** Rails developers new to MCP  
**Format:** Screen recording + voiceover

---

## Section 1 — Hook (0:00–0:45)

**[Screen: Terminal or finished demo showing Claude controlling the browser]**

> "What if you could describe what you want done in your browser — and your AI assistant just... does it? No Selenium setup, no test scripts, no brittle CSS selectors. Just tell Claude what you want and watch it happen in real time."

> "That's Playwright MCP, and today I'm going to show you exactly how to set it up with a Rails 8 app from scratch. By the end of this video you'll have Claude navigating your app, filling forms, and taking screenshots — all from a single plain-English prompt."

> "Let's get into it."

---

## Section 2 — What is Playwright MCP? (0:45–3:30)

**[Screen: Simple diagram or slide — MCP architecture]**

> "Before we touch any code, let me give you a 60-second mental model."

> "MCP stands for Model Context Protocol. It's an open standard from Anthropic that lets AI models like Claude call external tools. Think of it like a plugin system for AI — instead of Claude just generating text, it can reach out and actually *do things*."

> "Playwright is a browser automation library from Microsoft. You might know it from testing. It can open a real Chromium browser, navigate pages, click elements, fill forms — all programmatically."

> "Playwright MCP combines these two things. It runs a Playwright-powered MCP server that exposes browser control as tools Claude can call. Tools like:"

**[Screen: List the tool names]**

> "`browser_navigate` — go to a URL"  
> "`browser_click` — click an element"  
> "`browser_type` — type into a field"  
> "`browser_screenshot` — capture the current screen"  
> "`browser_snapshot` — get an accessibility tree of the page"

> "Here's the key insight: **you don't write any of this code.** You just describe what you want, and Claude figures out the selectors, the navigation flow, everything. It sees the page the same way a screen reader does — through the accessibility tree."

---

## Section 3 — Prerequisites (3:30–5:00)

**[Screen: Terminal, running version checks]**

> "Here's what you need before we start."

```bash
ruby -v     # Ruby 3.4 or higher
node -v     # Node.js 18 or higher — needed to run the MCP server via npx
claude -v   # Claude Code installed
```

> "Ruby and Rails you probably already have. Node.js is the one people miss — you need it because Playwright MCP runs as a Node process via `npx`. If you don't have it, grab it from nodejs.org."

> "Claude Code is Anthropic's official CLI. If you don't have it yet, there's a link in the description."

---

## Section 4 — Clone and setup (5:00–7:30)

**[Screen: Terminal]**

> "Let's get the project running. Clone the repo:"

```bash
git clone https://github.com/YOUR_USERNAME/rails-mcp-playwright
cd rails-mcp-playwright
```

> "Install Ruby dependencies:"

```bash
bundle install
```

> "Set up the database:"

```bash
bin/rails db:setup
```

> "`db:setup` does three things in one command: creates the database, runs migrations, and runs the seed file. The seed file creates 3 sample posts so we have something to look at right away."

> "You should see output confirming the posts were created. No errors."

---

## Section 5 — Understand the MCP config (7:30–10:00)

**[Screen: Open mcp-config.json in editor]**

> "Now let me show you how Playwright MCP is wired in. Open `mcp-config.json`."

```json
{
  "mcpServers": {
    "playwright": {
      "command": "npx",
      "args": ["@playwright/mcp@latest"]
    }
  }
}
```

> "This is the MCP server definition. It tells any MCP-compatible client: 'to start the Playwright server, run `npx @playwright/mcp@latest`.' Simple."

**[Screen: Open .claude/settings.json in editor]**

> "Now open `.claude/settings.json`. It's the same config."

> "The difference is *where* this file lives. Claude Code automatically reads `.claude/settings.json` from your project directory when you open it. So the moment you `cd` into this project and run `claude`, the Playwright MCP server is registered — no flags, no extra commands."

> "The first time you use it, npx will download `@playwright/mcp` to your npm cache. After that it's instant."

> "To confirm it's working once we're in Claude Code, you can type `/mcp` and you should see `playwright` in the list."

---

## Section 6 — Start the Rails app (10:00–11:00)

**[Screen: Terminal]**

```bash
bin/rails server
```

**[Screen: Browser — http://localhost:3000]**

> "Open http://localhost:3000. You should see the Posts index with the 3 seeded posts: 'Welcome to Playwright MCP', 'What is MCP?', and 'Rails + AI'."

> "This is what we're going to have Claude interact with."

---

## Section 7 — Open Claude Code with MCP (11:00–12:00)

**[Screen: New terminal tab, same project directory]**

```bash
claude
```

> "Open a new terminal tab, make sure you're in the project directory, and run `claude`. You're now in Claude Code."

> "Type `/mcp` and hit enter."

**[Screen: Show /mcp output listing the playwright server]**

> "There it is — `playwright` is listed. The MCP server is running. Claude now has access to Playwright's browser tools."

---

## Section 8 — Demo 1: Navigate and screenshot (12:00–14:00)

**[Screen: Claude Code terminal]**

> "Let's start simple. I'll ask Claude to open the app and take a screenshot."

**[Type this prompt:]**
```
Navigate to http://localhost:3000 and take a screenshot of the posts index page.
```

> "Watch what happens."

**[Narrate as Claude runs tools:]**

> "Claude calls `browser_navigate` to open localhost:3000..."  
> "Then `browser_screenshot` to capture the page..."  
> "And returns the screenshot directly in the terminal."

> "That's it. No configuration. No selectors. Just a plain English instruction."

---

## Section 9 — Demo 2: Create a post (14:00–17:00)

**[Screen: Claude Code terminal]**

> "Now let's do something more interesting. I'll tell Claude to create a new post."

**[Type this prompt:]**
```
Create a new post with title "Hello from Playwright MCP" and body "This post was created by Claude using browser automation."
```

**[Narrate as Claude runs tools:]**

> "Claude navigates to /posts/new..."  
> "Finds the title field and types into it..."  
> "Finds the body field..."  
> "Clicks the submit button..."  
> "And confirms the post was created."

**[Switch to browser, refresh http://localhost:3000]**

> "Back in the browser — there it is. The post is in the database. Claude did that with no test code, no selector maintenance, nothing."

---

## Section 10 — Demo 3: Edit and delete (17:00–19:00)

**[Screen: Claude Code terminal]**

> "Let's do two more to show you the range."

**[Type this prompt:]**
```
Edit the "Hello from Playwright MCP" post and change the title to "Created by AI".
```

**[Let it run, narrate briefly]**

> "And now delete one:"

**[Type this prompt:]**
```
Delete the "What is MCP?" post from the list.
```

**[Verify in browser]**

> "Full CRUD — create, read, update, delete — all via plain English prompts. No test file written."

---

## Section 11 — What's next + CTA (19:00–20:00)

**[Screen: Back to face cam or terminal overview]**

> "That's the full setup. Here's what I'd encourage you to try next:"

> "First — clone this repo, get it running locally, and experiment with your own prompts. The link is in the description."

> "Second — think about where this fits in your Rails workflow. This isn't just for demos. You can use it for exploratory QA, reproducing bugs, generating test cases, or onboarding new team members to a feature."

> "If you want a PDF with the full setup checklist and 20 example prompts you can copy-paste, grab it free at the link in the description. I put it together specifically for Rails developers getting started with MCP."

> "If this was useful, subscribe — I'm making more content on Rails and AI tooling. And drop a comment with what you end up building."

> "See you in the next one."

---

## Post-production checklist

- [ ] Add YouTube URL to `README.md`
- [ ] Add ConvertKit/Beehiiv email capture URL to `README.md`
- [ ] Replace `YOUR_USERNAME` in clone command (Section 4) with actual GitHub username
- [ ] Add end screen with subscribe prompt + related video card
- [ ] Add chapters to YouTube description matching section timestamps
- [ ] Pin repo link + email capture link in comments
