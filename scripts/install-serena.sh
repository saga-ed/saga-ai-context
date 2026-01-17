#!/bin/bash

# Serena MCP Installation Script
# This script installs Serena MCP for use with Claude Code or other MCP clients

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

log_info() {
  echo -e "${GREEN}[INFO]${NC} $1"
}

log_warn() {
  echo -e "${YELLOW}[WARN]${NC} $1"
}

log_error() {
  echo -e "${RED}[ERROR]${NC} $1"
}

log_step() {
  echo -e "${BLUE}[STEP]${NC} $1"
}

echo "================================"
echo "  Serena MCP Installation"
echo "================================"
echo ""

# Step 1: Check Python version
log_step "Checking Python version..."
if command -v python3 &> /dev/null; then
  PYTHON_VERSION=$(python3 --version 2>&1 | cut -d' ' -f2)
  PYTHON_MAJOR=$(echo $PYTHON_VERSION | cut -d'.' -f1)
  PYTHON_MINOR=$(echo $PYTHON_VERSION | cut -d'.' -f2)

  if [ "$PYTHON_MAJOR" -ge 3 ] && [ "$PYTHON_MINOR" -ge 11 ]; then
    log_info "Python $PYTHON_VERSION found ✓"
  else
    log_error "Python 3.11+ required, found $PYTHON_VERSION"
    log_info "Install Python 3.11+: https://www.python.org/downloads/"
    exit 1
  fi
else
  log_error "Python 3 not found"
  log_info "Install Python 3.11+: https://www.python.org/downloads/"
  exit 1
fi

# Step 2: Install uv (Python package manager)
log_step "Installing uv package manager..."
if command -v uvx &> /dev/null; then
  UV_VERSION=$(uvx --version 2>&1)
  log_info "uv already installed: $UV_VERSION ✓"
else
  log_info "Installing uv..."
  curl -LsSf https://astral.sh/uv/install.sh | sh

  # Add to PATH for current session
  export PATH="$HOME/.local/bin:$PATH"

  if command -v uvx &> /dev/null; then
    log_info "uv installed successfully ✓"
  else
    log_error "uv installation failed"
    log_info "Try manual install: curl -LsSf https://astral.sh/uv/install.sh | sh"
    exit 1
  fi
fi

# Step 3: Verify uvx works
log_step "Verifying uvx..."
UVX_VERSION=$(uvx --version 2>&1)
log_info "uvx version: $UVX_VERSION ✓"

# Step 4: Test Serena installation
log_step "Testing Serena..."
if uvx --from git+https://github.com/oraios/serena serena --help &> /dev/null; then
  log_info "Serena is accessible ✓"
else
  log_warn "Serena test failed - may need to download on first use"
fi

echo ""
echo "================================"
echo "  Installation Complete!"
echo "================================"
echo ""
echo "Next steps:"
echo ""
echo "1. Initialize Serena in your project:"
echo "   cd /path/to/your/project"
echo "   uvx --from git+https://github.com/oraios/serena serena project create --language typescript"
echo ""
echo "2. Create memories directory:"
echo "   mkdir -p .serena/memories"
echo ""
echo "3. (Optional) Configure MCP client for Claude Desktop:"
echo "   See: ~/dev/saga-ai-context/claude/serina/SERENA-QUICKSTART.md"
echo ""
echo "4. Run Serena MCP server (for Claude Desktop):"
echo "   uvx --from git+https://github.com/oraios/serena serena mcp"
echo ""
log_info "For Claude Code: Serena tools are available automatically when .serena/ exists"
