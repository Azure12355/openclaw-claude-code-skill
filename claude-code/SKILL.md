---
name: claude-code
description: Integrate with Claude Code for AI-powered development. Use when user needs to interact with Claude Code CLI, send tasks to Claude Code on the web, manage Claude Code sessions, or leverage Claude Code capabilities for code analysis, debugging, feature implementation, and automation tasks.
---

# Claude Code Integration

This skill provides integration with Claude Code, Anthropic's AI-powered coding assistant that works in your terminal, IDE, web, and CI/CD pipelines.

## Quick Start

### Installation Check

Verify Claude Code is installed:

```bash
claude --version
```

If not installed:

```bash
# macOS/Linux/WSL
curl -fsSL https://claude.ai/install.sh | bash

# Windows PowerShell
irm https://claude.ai/install.ps1 | iex
```

### Basic Usage

Start interactive session:

```bash
cd your-project
claude
```

Run one-time task:

```bash
claude "add error handling to the user authentication function"
```

Query only (non-interactive):

```bash
claude -p "explain how the database connection works"
```

## Core Workflows

### 1. Code Analysis & Understanding

**Ask Claude Code questions about your codebase:**

```bash
claude -p "what does this project do?"
claude -p "explain the folder structure"
claude -p "where is the main entry point?"
claude -p "what technologies does this project use?"
```

### 2. Feature Implementation

**Describe features in plain English:**

```bash
claude "add user registration with email verification"
claude "implement rate limiting for the API endpoints"
claude "create a dashboard component showing user statistics"
```

Claude Code will:
1. Analyze your codebase
2. Plan the implementation
3. Show proposed changes
4. Ask for approval
5. Make the edits
6. Run tests if available

### 3. Debugging & Bug Fixes

**Describe bugs or paste error messages:**

```bash
claude "fix the authentication bug when users submit empty forms"
claude "there's a memory leak in the data processing pipeline"
claude "the following error appears when running tests: [paste error]"
```

### 4. Git Operations

**Conversational Git workflow:**

```bash
claude "what files have I changed?"
claude "commit my changes with a descriptive message"
claude "create a new branch called feature/authentication"
claude "show me the last 5 commits"
claude "help me resolve merge conflicts"
```

Or use built-in command:

```bash
claude commit
```

### 5. Code Refactoring

**Refactor code with natural language:**

```bash
claude "refactor the authentication module to use async/await instead of callbacks"
claude "extract the validation logic into a separate module"
claude "simplify the data transformation pipeline"
```

### 6. Test Writing & Coverage

**Generate tests:**

```bash
claude "write unit tests for the calculator functions"
claude "add integration tests for the user API endpoints"
claude "create test cases for edge cases in the payment processing"
```

### 7. Documentation Updates

**Update docs automatically:**

```bash
claude "update README with installation instructions"
claude "add API documentation for the new endpoints"
claude "update CHANGELOG with recent changes"
```

## Web Execution (Remote Tasks)

### Send Tasks to Web

Execute tasks in the cloud by prefixing with `&`:

```bash
claude "& Fix the authentication bug in src/auth/login.ts"
```

This creates a remote session on claude.ai/code that runs in the background while you continue working locally.

**Benefits:**
- Run multiple tasks in parallel
- Work on repos you don't have locally
- No resource drain on your machine
- Monitor progress from anywhere

### Start Remote Task Directly

```bash
claude --remote "Fix the authentication bug in src/auth/login.ts"
```

### Monitor Remote Sessions

```bash
# Within Claude Code
/tasks

# List all background sessions with status
```

### Teleport Sessions to Terminal

Pull a web session back to your local terminal:

```bash
# From within Claude Code
/teleport
# or
/tp

# From command line
claude --teleport
```

**Requirements for teleporting:**
- Clean git state (stash uncommitted changes first)
- Correct repository (same repo, not a fork)
- Branch pushed to remote
- Same Claude.ai account

## MCP Integration

### What MCP Enables

Claude Code can connect to external tools via Model Context Protocol (MCP):

- **Issue Trackers:** Implement features from JIRA, Linear, GitHub Issues
- **Databases:** Query PostgreSQL, MySQL, MongoDB directly
- **Cloud Services:** AWS, GCP, Azure, Sentry, Datadog
- **Design Tools:** Figma, Notion, Google Drive
- **Communication:** Slack, Gmail, Asana

### Adding MCP Servers

**HTTP/SSE servers (remote):**

```bash
claude mcp add --transport http notion https://mcp.notion.com/mcp
claude mcp add --transport sse asana https://mcp.asana.com/sse
```

**Stdio servers (local):**

```bash
claude mcp add --transport stdio airtable -- npx -y airtable-mcp-server
```

**With authentication:**

```bash
claude mcp add --transport http github https://api.githubcopilot.com/mcp/
claude mcp add --transport http secure-api https://api.example.com/mcp \
  --header "Authorization: Bearer your-token"
```

### Manage MCP Servers

```bash
# List all servers
claude mcp list

# Get details for specific server
claude mcp get github

# Remove a server
claude mcp remove github

# Within Claude Code, check status
/mcp
```

### MCP Scopes

Configure servers at different levels:

- **Local** (default): Stored in `~/.claude.json`, private to you
- **Project**: Stored in `.mcp.json` in project root, shared with team
- **User**: Stored in `~/.claude.json`, available across all projects

```bash
# Project-scoped (team-shared)
claude mcp add --transport http postgres --scope project https://mcp.example.com/db

# User-scoped (personal, cross-project)
claude mcp add --transport http sentry --scope user https://mcp.sentry.dev/mcp
```

### Using MCP Tools

After configuring MCP servers, ask Claude Code naturally:

```bash
# Query database
claude -p "what's our total revenue this month?"
claude -p "find users who haven't made a purchase in 90 days"

# Query issue tracker
claude -p "show me all open issues assigned to me"
claude -p "implement the feature described in JIRA issue ENG-4521"

# Check monitoring
claude -p "what are the most common errors in the last 24 hours?"
claude -p "check Sentry for errors after the deployment"
```

## Essential Commands

| Command | Description | Example |
|----------|-------------|----------|
| `claude` | Start interactive mode | `claude` |
| `claude "task"` | Run one-time task | `claude "fix build error"` |
| `claude -p "query"` | One-off query, exit | `claude -p "explain this function"` |
| `claude -c` | Continue recent conversation | `claude -c` |
| `claude -r` | Resume previous conversation | `claude -r` |
| `claude commit` | Create Git commit | `claude commit` |
| `/clear` | Clear conversation history | `/clear` |
| `/help` | Show available commands | `/help` |
| `exit` | Exit Claude Code | `exit` |
| `/mcp` | Check MCP server status | `/mcp` |
| `/tasks` | List background sessions | `/tasks` |
| `/teleport` | Teleport web session to terminal | `/teleport` |

## Environment Variables

Configure Claude Code behavior:

```bash
# Set maximum MCP output tokens (default: 25,000)
export MAX_MCP_OUTPUT_TOKENS=50000

# Enable/disable MCP tool search (default: auto at 10% threshold)
export ENABLE_TOOL_SEARCH=auto:5  # 5% threshold
export ENABLE_TOOL_SEARCH=false  # Disable entirely

# Remote environment selection
# (Configure default for web sessions)
claude /remote-env
```

## Advanced Patterns

### Plan Locally, Execute Remotely

For complex tasks, collaborate on approach first:

```bash
# Start in plan mode (read-only exploration)
claude --permission-mode plan

# Review the plan together
# Then send to web for autonomous execution
& Execute the migration plan we discussed
```

### Parallel Task Execution

Run multiple independent tasks simultaneously:

```bash
claude "& Fix flaky test in auth.spec.ts"
claude "& Update API documentation"
claude "& Refactor logger to use structured output"
```

Monitor all with `/tasks`.

### Unix Philosophy (Piping)

Claude Code is composable:

```bash
# Monitor logs and get alerts
tail -f app.log | claude -p "Slack me if you see any anomalies"

# CI/CD automation
claude -p "If there are new text strings, translate them into French and raise a PR"
```

### Hooks & Automation

Configure `.claude/settings.json` for automated workflows:

```json
{
  "hooks": {
    "SessionStart": [
      {
        "matcher": "startup",
        "hooks": [
          {
            "type": "command",
            "command": "\"$CLAUDE_PROJECT_DIR\"/scripts/install_pkgs.sh"
          }
        ]
      }
    ]
  }
}
```

## Cloud Environments (Claude Code on Web)

Claude Code on web provides secure cloud environments with:

**Pre-installed tools:**
- Python 3.x (pip, poetry, common libraries)
- Node.js LTS (npm, yarn, pnpm, bun)
- Ruby 3.3.6 (gem, bundler, rbenv)
- PHP 8.4.14
- Java (OpenJDK, Maven, Gradle)
- Go (stable, modules)
- Rust (toolchain, cargo)
- C++ (GCC, Clang)

**Databases:**
- PostgreSQL 16
- Redis 7.0

**Network access:**
- Limited (default): Only allowlisted domains
- Full: Unrestricted internet access
- None: No network access

Configure environments at [claude.ai/code](https://claude.ai/code).

## Troubleshooting

### Claude Code Not Found

```bash
# Reinstall
curl -fsSL https://claude.ai/install.sh | bash
```

### Authentication Issues

```bash
# Re-login
claude /login
```

### Session History Issues

```bash
# Clear conversation history
/clear
```

### MCP Server Not Working

```bash
# Check server status
claude mcp list
claude mcp get <server-name>

# Within Claude Code
/mcp

# Re-add server if needed
claude mcp remove <server-name>
claude mcp add <options>
```

### Teleport Fails

```bash
# Stash uncommitted changes
git stash

# Ensure correct repository
git remote -v

# Fetch latest changes
git fetch origin
```

## Best Practices

1. **Be Specific:** Clear, detailed prompts get better results
2. **Iterate:** Review changes, provide feedback, iterate
3. **Use MCP:** Connect external tools for more power
4. **Leverage Web:** Use remote execution for long-running tasks
5. **Plan Complex Tasks:** Use plan mode for complex work
6. **Review Diff:** Always review changes before committing
7. **Test Incrementally:** Ask Claude Code to test after changes

## When to Use Claude Code vs OpenClaw

**Use Claude Code when:**
- Deep code analysis and understanding
- Direct file editing and code generation
- Complex refactoring tasks
- Git operations and version control
- Building new features from descriptions
- Debugging and bug fixing
- Test generation and execution
- MCP tool integration (databases, APIs, etc.)

**Use OpenClaw when:**
- General assistance and chat
- System operations and file management
- Web browsing and information retrieval
- Task automation and scheduling
- Cross-tool orchestration
- Personal assistant tasks

## Additional Resources

- **Full Documentation:** https://code.claude.com/docs
- **Claude Code Web:** https://claude.ai/code
- **MCP Protocol:** https://modelcontextprotocol.io
- **Community:** https://www.anthropic.com/discord

## Security Notes

- Remote sessions run in isolated cloud environments
- Network access is controlled via allowlists
- Git operations go through dedicated proxy
- MCP servers can be scoped (local/project/user)
- Credentials stored securely in `~/.claude.json`
