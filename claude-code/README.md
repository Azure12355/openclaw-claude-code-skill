# Claude Code Skill for OpenClaw

This skill provides comprehensive integration with Claude Code, Anthropic's AI-powered coding assistant.

## What This Skill Provides

1. **Comprehensive Documentation**: Full coverage of Claude Code capabilities
2. **CLI Reference**: Complete command-line interface documentation
3. **MCP Integration**: Guide to connecting external tools via MCP
4. **Best Practices**: Proven patterns for effective use
5. **Installation Checker**: Script to verify Claude Code setup

## Installation

### 1. Package the Skill

```bash
cd /root/.openclaw/workspace
python3 /root/.nvm/versions/node/v22.22.0/lib/node_modules/openclaw/scripts/package_skill.py claude-code
```

This creates `claude-code.skill` file.

### 2. Install the Skill

Copy the `.skill` file to your OpenClaw skills directory:

```bash
cp claude-code.skill ~/.openclaw/skills/
```

Or use OpenClaw's skill installation interface.

## Usage

Once installed, this skill triggers when OpenClaw detects requests related to:

- Claude Code CLI usage
- AI-powered coding tasks
- Code analysis and debugging
- Git operations with AI assistance
- MCP server configuration
- Remote code execution on web
- Feature implementation and refactoring

### Example Triggers

"Use Claude Code to analyze this codebase"
"Install Claude Code MCP servers"
"Send this task to Claude Code on the web"
"Create a Git commit with Claude Code"
"Connect Claude Code to PostgreSQL"
"Debug this error with Claude Code"

## Skill Structure

```
claude-code/
├── SKILL.md                        # Main skill documentation
├── README.md                       # This file
├── references/
│   ├── CLI_REFERENCE.md            # Complete CLI command reference
│   └── MCP_SERVERS.md            # Popular MCP servers guide
└── scripts/
    └── check-installation.sh        # Installation checker script
```

## Running the Installation Checker

```bash
bash /root/.openclaw/workspace/claude-code/scripts/check-installation.sh
```

This script verifies:
- Claude Code installation
- Authentication status
- MCP server configuration
- Project settings
- Environment variables
- Git integration

## Key Topics Covered

### 1. Claude Code Basics
- Installation methods (native, Homebrew, WinGet)
- Authentication
- Starting sessions
- Common commands

### 2. Core Workflows
- Code analysis and understanding
- Feature implementation
- Debugging and bug fixes
- Git operations
- Code refactoring
- Test writing
- Documentation updates

### 3. Remote/Web Execution
- Sending tasks to Claude Code on web
- Parallel task execution
- Monitoring remote sessions
- Teleporting sessions to terminal

### 4. MCP Integration
- Adding MCP servers (HTTP, SSE, stdio)
- Popular MCP servers list
- Authentication methods
- Managing MCP servers
- MCP scopes (local, project, user)

### 5. Advanced Patterns
- Plan locally, execute remotely
- Unix philosophy (piping)
- Hooks and automation
- Cloud environments
- Troubleshooting

## Environment Variables

The skill documents these important environment variables:

- `MAX_MCP_OUTPUT_TOKENS` - Maximum MCP output tokens
- `ENABLE_TOOL_SEARCH` - MCP tool search behavior
- `CLAUDE_PROJECT_DIR` - Project directory path
- `CLAUDE_PLUGIN_ROOT` - Plugin directory path
- `CLAUDE_CODE_REMOTE` - Remote session flag
- `CLAUDE_ENV_FILE` - Environment persistence file

## MCP Servers

The skill includes a comprehensive guide to popular MCP servers:

- **Development**: GitHub, GitLab, Notion
- **Databases**: PostgreSQL, MySQL, MongoDB, SQLite
- **Monitoring**: Sentry, Datadog
- **Cloud**: AWS, GCP, Azure
- **Communication**: Slack, Gmail, Asana
- **Design**: Figma, Google Drive
- **Issue Trackers**: JIRA, Linear
- **E-commerce**: Stripe, Shopify
- **Social**: Twitter/X
- **Analytics**: Google Analytics

## When to Use Claude Code vs OpenClaw

**Use Claude Code when:**
- Deep code analysis and understanding
- Direct file editing and code generation
- Complex refactoring tasks
- Git operations and version control
- Building new features from descriptions
- Debugging and bug fixing
- Test generation and execution
- MCP tool integration

**Use OpenClaw when:**
- General assistance and chat
- System operations and file management
- Web browsing and information retrieval
- Task automation and scheduling
- Cross-tool orchestration
- Personal assistant tasks

## Documentation

- **Claude Code Docs**: https://code.claude.com/docs
- **Claude Code Web**: https://claude.ai/code
- **MCP Protocol**: https://modelcontextprotocol.io
- **Community**: https://www.anthropic.com/discord

## Contributing

To extend or modify this skill:

1. Edit relevant files (SKILL.md, references/, scripts/)
2. Test changes locally
3. Re-package: `python3 .../package_skill.py claude-code`
4. Re-install in OpenClaw

## License

This skill is provided as-is for use with OpenClaw and Claude Code.
