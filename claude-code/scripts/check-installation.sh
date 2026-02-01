#!/bin/bash
# Claude Code Installation Checker
# This script checks if Claude Code is properly installed and configured

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}=== Claude Code Installation Checker ===${NC}\n"

# Check if claude command exists
echo -e "${YELLOW}Checking for claude command...${NC}"
if command -v claude &> /dev/null; then
    echo -e "${GREEN}✓ Claude Code is installed${NC}"
    claude --version
else
    echo -e "${RED}✗ Claude Code is not installed${NC}"
    echo ""
    echo "To install Claude Code:"
    echo "  macOS/Linux/WSL:"
    echo "    curl -fsSL https://claude.ai/install.sh | bash"
    echo ""
    echo "  Windows PowerShell:"
    echo "    irm https://claude.ai/install.ps1 | iex"
    exit 1
fi

echo ""

# Check if user is logged in
echo -e "${YELLOW}Checking authentication status...${NC}"
if [ -f ~/.claude.json ]; then
    echo -e "${GREEN}✓ Claude Code configuration file exists${NC}"
    if grep -q "apiKey\|accessToken\|credentials" ~/.claude.json 2>/dev/null; then
        echo -e "${GREEN}✓ User appears to be logged in${NC}"
    else
        echo -e "${YELLOW}⚠ Configuration file exists but no credentials found${NC}"
        echo "  Run 'claude /login' to authenticate"
    fi
else
    echo -e "${YELLOW}⚠ Claude Code configuration file not found${NC}"
    echo "  Run 'claude /login' to authenticate"
fi

echo ""

# Check for MCP servers
echo -e "${YELLOW}Checking MCP servers...${NC}"
if command -v claude &> /dev/null; then
    MCP_COUNT=$(claude mcp list 2>/dev/null | grep -c "^[a-zA-Z]" || echo "0")
    if [ "$MCP_COUNT" -gt 0 ]; then
        echo -e "${GREEN}✓ Found $MCP_COUNT configured MCP server(s)${NC}"
        claude mcp list 2>/dev/null | head -10
    else
        echo -e "${YELLOW}⚠ No MCP servers configured${NC}"
        echo "  Add MCP servers with: claude mcp add --transport <type> <name> <url>"
    fi
else
    echo -e "${RED}✗ Cannot check MCP servers (claude not installed)${NC}"
fi

echo ""

# Check for project-specific configuration
echo -e "${YELLOW}Checking project configuration...${NC}"
if [ -f .mcp.json ]; then
    echo -e "${GREEN}✓ Project MCP configuration found (.mcp.json)${NC}"
    if [ -r .mcp.json ]; then
        echo "  Project-scoped MCP servers:"
        grep -E '^\s*"' .mcp.json | grep -oP '"\K[^"]+' | head -5
    fi
else
    echo -e "${YELLOW}⚠ No project MCP configuration (.mcp.json)${NC}"
fi

if [ -f .claude/settings.json ]; then
    echo -e "${GREEN}✓ Project settings found (.claude/settings.json)${NC}"
else
    echo -e "${YELLOW}⚠ No project settings (.claude/settings.json)${NC}"
fi

echo ""

# Check environment variables
echo -e "${YELLOW}Checking Claude Code environment variables...${NC}"
if [ -n "$MAX_MCP_OUTPUT_TOKENS" ]; then
    echo -e "${GREEN}✓ MAX_MCP_OUTPUT_TOKENS is set to: $MAX_MCP_OUTPUT_TOKENS${NC}"
else
    echo -e "${YELLOW}⚠ MAX_MCP_OUTPUT_TOKENS not set (using default: 25,000)${NC}"
fi

if [ -n "$ENABLE_TOOL_SEARCH" ]; then
    echo -e "${GREEN}✓ ENABLE_TOOL_SEARCH is set to: $ENABLE_TOOL_SEARCH${NC}"
else
    echo -e "${YELLOW}⚠ ENABLE_TOOL_SEARCH not set (using default: auto)${NC}"
fi

echo ""

# Check git configuration (for Claude Code Git integration)
echo -e "${YELLOW}Checking Git configuration...${NC}"
if command -v git &> /dev/null; then
    echo -e "${GREEN}✓ Git is installed${NC}"
    if git rev-parse --git-dir > /dev/null 2>&1; then
        echo -e "${GREEN}✓ Current directory is a Git repository${NC}"
        BRANCH=$(git branch --show-current 2>/dev/null || echo "detached")
        echo "  Current branch: $BRANCH"
    else
        echo -e "${YELLOW}⚠ Current directory is not a Git repository${NC}"
    fi
else
    echo -e "${YELLOW}⚠ Git is not installed${NC}"
    echo "  Git is optional but recommended for Claude Code"
fi

echo ""
echo -e "${BLUE}=== Summary ===${NC}"
echo -e "${GREEN}Claude Code is ready to use!${NC}"
echo ""
echo "Common commands:"
echo "  claude                    - Start interactive mode"
echo "  claude \"task\"             - Run a one-time task"
echo "  claude -p \"query\"         - Query only (non-interactive)"
echo "  claude mcp list            - List MCP servers"
echo "  /mcp                      - Check MCP status (in Claude Code)"
echo ""
echo "For more help: claude --help or /help (in Claude Code)"
echo "Documentation: https://code.claude.com/docs"
