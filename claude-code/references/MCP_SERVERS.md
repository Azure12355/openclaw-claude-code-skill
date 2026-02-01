# MCP Servers Reference

Popular and commonly used MCP (Model Context Protocol) servers for Claude Code.

## What Are MCP Servers?

MCP servers extend Claude Code's capabilities by connecting to external tools, databases, APIs, and services. With MCP servers, Claude Code can:

- Query databases directly (PostgreSQL, MySQL, MongoDB)
- Access issue trackers (JIRA, Linear, GitHub Issues)
- Monitor services (Sentry, Datadog, PagerDuty)
- Integrate with design tools (Figma, Notion, Google Drive)
- Automate workflows (Slack, Gmail, Asana)
- And much more

## Installation Methods

### HTTP/SSE Servers (Remote)
Best for cloud-based services and APIs.

```bash
# HTTP
claude mcp add --transport http <name> <url> [--header "Key: Value"]

# SSE
claude mcp add --transport sse <name> <url> [--header "Key: Value"]
```

### Stdio Servers (Local)
Best for tools that need direct system access or custom scripts.

```bash
claude mcp add --transport stdio <name> -- <command> [args...] \
  [--env VAR=value]
```

### With Authentication
Many servers require API keys or tokens.

```bash
# Bearer token
claude mcp add --transport http github \
  https://api.githubcopilot.com/mcp/ \
  --header "Authorization: Bearer your-token"

# API key header
claude mcp add --transport sse sentry \
  https://mcp.sentry.dev/mcp \
  --header "X-API-Key: your-key"

# Environment variable in stdio
claude mcp add --transport stdio db \
  --env DATABASE_URL=postgresql://user:pass@localhost:5432/db \
  -- npx -y @bytebase/dbhub
```

## Popular MCP Servers

### Development Tools

#### GitHub MCP
Provides access to GitHub repositories, issues, PRs, and code review.

```bash
claude mcp add --transport http github https://api.githubcopilot.com/mcp/
```

**Capabilities:**
- Review pull requests
- Create and manage issues
- Browse repositories
- Analyze code patterns
- Manage branches and commits

**Example queries:**
- "Review PR #456 and suggest improvements"
- "Create a new issue for the bug we just found"
- "Show me all open PRs assigned to me"

**Documentation:** https://github.com/modelcontextprotocol/servers

#### GitLab MCP
Access GitLab repositories and CI/CD pipelines.

```bash
claude mcp add --transport http gitlab https://mcp.gitlab.com/mcp/
```

**Capabilities:**
- Manage merge requests
- Access CI/CD pipelines
- Browse code
- Manage issues

#### Notion MCP
Integrate with Notion databases and pages.

```bash
claude mcp add --transport http notion https://mcp.notion.com/mcp
```

**Capabilities:**
- Query Notion databases
- Create and edit pages
- Read and write content
- Search workspace

**Example queries:**
- "Create a Notion page for our meeting notes"
- "Query the tasks database for items due this week"
- "Update the project tracking page with latest status"

### Databases

#### PostgreSQL MCP
Query PostgreSQL databases directly.

```bash
claude mcp add --transport stdio postgres \
  -- npx -y @modelcontextprotocol/server-postgres \
  --connection-string postgresql://user:password@localhost:5432/dbname
```

**Capabilities:**
- Execute SQL queries
- Explore database schema
- Analyze tables and relationships
- Generate reports

**Example queries:**
- "What's our total revenue this month?"
- "Find customers who haven't made a purchase in 90 days"
- "Show me the schema for the orders table"
- "Calculate the average order value by region"

#### MySQL MCP
Query MySQL databases.

```bash
claude mcp add --transport stdio mysql \
  -- npx -y @modelcontextprotocol/server-mysql \
  --connection-string mysql://user:password@localhost:3306/dbname
```

#### MongoDB MCP
Query MongoDB databases.

```bash
claude mcp add --transport stdio mongodb \
  -- npx -y @modelcontextprotocol/server-mongodb \
  --connection-string mongodb://user:password@localhost:27017/dbname
```

#### SQLite MCP
Query SQLite databases.

```bash
claude mcp add --transport stdio sqlite \
  -- npx -y @modelcontextprotocol/server-sqlite \
  --connection-string /path/to/database.db
```

### Monitoring & Observability

#### Sentry MCP
Monitor errors and performance with Sentry.

```bash
claude mcp add --transport http sentry https://mcp.sentry.dev/mcp
```

**Capabilities:**
- Query error events
- Filter by environment, release, or user
- View stack traces
- Analyze error patterns

**Example queries:**
- "What are the most common errors in the last 24 hours?"
- "Show me the stack trace for error ID abc123"
- "Which deployment introduced these new errors?"
- "How has error rate changed since the last release?"

**Authentication:** Requires Sentry auth token (configure via `/mcp` after adding)

#### Datadog MCP
Access Datadog metrics, logs, and traces.

```bash
claude mcp add --transport http datadog https://mcp.datadoghq.com/mcp
```

**Capabilities:**
- Query metrics and dashboards
- Access logs
- View traces
- Monitor infrastructure

**Example queries:**
- "Show me the CPU usage trend over the last week"
- "Are there any unusual patterns in error rates?"
- "What's the current response time for the API?"

### Cloud Services

#### AWS MCP
Interact with AWS services.

```bash
claude mcp add --transport stdio aws \
  -- npx -y @modelcontextprotocol/server-aws \
  --region us-east-1
```

**Requirements:** AWS credentials configured in environment or ~/.aws/credentials

**Capabilities:**
- Query EC2 instances
- Access S3 buckets
- Manage Lambda functions
- View CloudWatch logs

**Example queries:**
- "List all running EC2 instances"
- "What's the size of our S3 buckets?"
- "Show me Lambda functions with errors"

#### GCP MCP
Interact with Google Cloud Platform services.

```bash
claude mcp add --transport stdio gcp \
  -- npx -y @modelcontextprotocol/server-gcp \
  --project your-project-id
```

**Requirements:** GCP credentials configured via gcloud

#### Azure MCP
Interact with Azure services.

```bash
claude mcp add --transport stdio azure \
  -- npx -y @modelcontextprotocol/server-azure \
  --subscription your-subscription-id
```

### Communication Tools

#### Slack MCP
Send messages and query Slack channels.

```bash
claude mcp add --transport http slack https://mcp.slack.com/mcp
```

**Capabilities:**
- Send messages to channels
- Query message history
- Access user and channel information

**Example queries:**
- "Post a summary in #general about our deployment"
- "What decisions were made in #engineering this week?"
- "Send a DM to @john about the bug fix"

#### Gmail MCP
Manage Gmail messages.

```bash
claude mcp add --transport http gmail https://mcp.gmail.com/mcp
```

**Capabilities:**
- Search emails
- Send messages
- Organize inbox
- Manage drafts

**Example queries:**
- "Find all emails from the CEO this week"
- "Draft a response to the customer complaint"
- "What follow-ups are pending from yesterday?"

#### Asana MCP
Manage Asana tasks and projects.

```bash
claude mcp add --transport sse asana https://mcp.asana.com/sse
```

**Capabilities:**
- Query and create tasks
- Manage projects
- Access team information
- Update task status

**Example queries:**
- "Show me all tasks due this week"
- "Create a new task for the feature request"
- "What's blocking the launch task?"

### Design Tools

#### Figma MCP
Access Figma designs and components.

```bash
claude mcp add --transport http figma https://mcp.figma.com/mcp
```

**Capabilities:**
- Access designs
- Query components
- Get design specifications
- Extract styles

**Example queries:**
- "Show me the design for the login screen"
- "What's the color palette used in this design?"
- "Extract all buttons from the dashboard design"

#### Google Drive MCP
Access Google Drive files and documents.

```bash
claude mcp add --transport http gdrive https://mcp.googleapis.com/mcp
```

**Capabilities:**
- List and access files
- Read document content
- Create and edit files
- Search Drive

### Issue Trackers

#### JIRA MCP
Integrate with Atlassian JIRA.

```bash
claude mcp add --transport http jira https://mcp.atlassian.com/mcp
```

**Capabilities:**
- Query issues
- Create and update tickets
- Access project information
- Manage workflows

**Example queries:**
- "Show me all open bugs in the backend project"
- "Create a JIRA ticket for the crash we just found"
- "What's the status of feature ENG-4521?"

#### Linear MCP
Manage Linear issues and projects.

```bash
claude mcp add --transport http linear https://mcp.linear.app/mcp
```

### E-commerce & Payments

#### Stripe MCP
Access Stripe payments and customers.

```bash
claude mcp add --transport http stripe https://mcp.stripe.com/mcp
```

**Capabilities:**
- Query payments and transactions
- Manage customers
- Access invoices
- Monitor refunds

**Example queries:**
- "What's our total revenue this month?"
- "Find customers with failed payments"
- "Show me the recent refunds"

#### Shopify MCP
Manage Shopify store and orders.

```bash
claude mcp add --transport http shopify https://mcp.shopify.com/mcp
```

**Capabilities:**
- Query orders and products
- Manage customers
- Access inventory
- Monitor sales

### Content Management

#### Contentful MCP
Access Contentful CMS.

```bash
claude mcp add --transport http contentful https://mcp.contentful.com/mcp
```

**Capabilities:**
- Query content entries
- Manage assets
- Access spaces and environments

#### WordPress MCP
Manage WordPress sites.

```bash
claude mcp add --transport http wordpress https://mcp.wordpress.com/mcp
```

**Capabilities:**
- Query posts and pages
- Manage comments
- Access media library
- Create content

### Social Media

#### Twitter/X MCP
Access Twitter data and post tweets.

```bash
claude mcp add --transport http twitter https://mcp.twitter.com/mcp
```

**Capabilities:**
- Post tweets
- Query timeline
- Search tweets
- Access user profiles

### Analytics

#### Google Analytics MCP
Query Google Analytics data.

```bash
claude mcp add --transport http ga https://mcp.google.com/analytics/mcp
```

**Capabilities:**
- Query traffic and users
- Access dimensions and metrics
- Generate reports

**Example queries:**
- "What was our traffic last week?"
- "How many new users signed up from the marketing campaign?"

## MCP Server Scopes

### Local Scope (Default)
Stored in `~/.claude.json`, private to you.

```bash
claude mcp add --transport http stripe --scope local https://mcp.stripe.com
```

**Use for:**
- Personal development servers
- Experimental configurations
- Sensitive credentials specific to one project

### Project Scope
Stored in `.mcp.json` in project root, shared with team.

```bash
claude mcp add --transport http postgres --scope project \
  https://mcp.example.com/db
```

**Creates/updates:** `.mcp.json` in project directory

**Use for:**
- Team-shared servers
- Project-specific tools
- Services required for collaboration

**Note:** Claude Code prompts for approval before using project-scoped servers from `.mcp.json`.

### User Scope
Stored in `~/.claude.json`, available across all projects.

```bash
claude mcp add --transport http hubspot --scope user \
  https://mcp.hubspot.com/anthropic
```

**Use for:**
- Personal utilities across multiple projects
- Development tools used frequently
- Services you use across different projects

## Managing MCP Servers

### List All Servers
```bash
claude mcp list
```

### Get Server Details
```bash
claude mcp get github
claude mcp get notion
```

### Remove a Server
```bash
claude mcp remove github
```

### Check Status (Within Claude Code)
```bash
/mcp
```

Shows:
- All configured MCP servers
- Connection status (connected/disconnected)
- Available tools from each server

### Reset Project Approvals
```bash
claude mcp reset-project-choices
```

Re-prompts for approval of project-scoped MCP servers.

## MCP Authentication

Many remote MCP servers require authentication. Common methods:

### OAuth 2.0
Used by GitHub, Google, Slack, etc.

1. Add the server
2. Run `/mcp` within Claude Code
3. Select "Authenticate" for the server
4. Follow OAuth flow in browser

### API Keys / Tokens
Used by Sentry, Stripe, etc.

```bash
# Add with header
claude mcp add --transport http sentry https://mcp.sentry.dev/mcp \
  --header "X-API-Key: your-key"

# Or configure after adding via /mcp
```

### Environment Variables
Used in stdio servers.

```bash
claude mcp add --transport stdio db \
  --env DATABASE_URL=postgresql://user:pass@localhost:5432/db \
  -- npx -y @bytebase/dbhub
```

## MCP Output Limits

When MCP tools produce large outputs, Claude Code displays warnings:

- **Warning threshold:** 10,000 tokens
- **Default limit:** 25,000 tokens
- **Configurable limit:** Set via environment variable

Increase limit for large outputs:
```bash
export MAX_MCP_OUTPUT_TOKENS=50000
claude
```

## MCP Tool Search

When you have many MCP servers, Tool Search loads tools on-demand:

- **Default mode:** Activates when MCP tools exceed 10% of context
- **Auto mode:** `ENABLE_TOOL_SEARCH=auto`
- **Custom threshold:** `ENABLE_TOOL_SEARCH=auto:5` (5%)
- **Always enabled:** `ENABLE_TOOL_SEARCH=true`
- **Disabled:** `ENABLE_TOOL_SEARCH=false`

## Plugin MCP Servers

Plugins can bundle MCP servers that auto-start when enabled.

**Configuration in plugin:**
```json
{
  "name": "my-plugin",
  "mcpServers": {
    "plugin-api": {
      "command": "${CLAUDE_PLUGIN_ROOT}/servers/api-server",
      "args": ["--port", "8080"]
    }
  }
}
```

Or in `.mcp.json` at plugin root:
```json
{
  "database-tools": {
    "command": "${CLAUDE_PLUGIN_ROOT}/servers/db-server",
    "args": ["--config", "${CLAUDE_PLUGIN_ROOT}/config.json"],
    "env": {
      "DB_URL": "${DB_URL}"
    }
  }
}
```

## Finding More MCP Servers

Official MCP servers registry:
- **GitHub:** https://github.com/modelcontextprotocol/servers
- **MCP Hub:** https://modelcontextprotocol.io/servers

Community and third-party servers are constantly being added.

## Building Custom MCP Servers

Create custom MCP servers for your specific tools and workflows.

**Documentation:** https://modelcontextprotocol.io

**Quick start:**
1. Implement MCP server in your preferred language
2. Expose tools, resources, and prompts
3. Configure in Claude Code via `claude mcp add`

## Best Practices

1. **Use appropriate scope:**
   - Local for personal/experimental
   - Project for team collaboration
   - User for cross-project utilities

2. **Secure credentials:**
   - Use environment variables for sensitive data
   - Never commit API keys to `.mcp.json`
   - Use `${VAR:-default}` expansion

3. **Monitor MCP usage:**
   - Check `/mcp` status regularly
   - Monitor token usage from large outputs
   - Use Tool Search for many servers

4. **Test before production:**
   - Verify server connection with `/mcp`
   - Test queries before relying on them
   - Have fallback processes ready

5. **Document your servers:**
   - Keep notes on server capabilities
   - Document example queries
   - Share with team for project-scoped servers
