#!/bin/bash

# Sync shared memories to all saga-derived repos
# Usage: ./sync-memories.sh [repo1 repo2 ...]
# If no repos specified, syncs to all known repos

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SHARED_MEMORIES_DIR="$SCRIPT_DIR/memories"

# Default repos - modify as needed
DEFAULT_REPOS=("thrive" "coach" "soa")

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Shared memory files to sync
SHARED_MEMORIES=(
  "typescript_conventions.md"
  "inversify_patterns.md"
  "vitest_testing.md"
  "turborepo_commands.md"
)

log_info() {
  echo -e "${GREEN}[INFO]${NC} $1"
}

log_warn() {
  echo -e "${YELLOW}[WARN]${NC} $1"
}

log_error() {
  echo -e "${RED}[ERROR]${NC} $1"
}

sync_to_repo() {
  local repo_name="$1"
  local repo_path="$HOME/dev/$repo_name"
  local dest_dir="$repo_path/.serena/memories"

  echo ""
  log_info "Processing: $repo_name"

  # Check if repo exists
  if [ ! -d "$repo_path" ]; then
    log_warn "Repo not found: $repo_path - skipping"
    return
  fi

  # Check if .serena/memories exists
  if [ ! -d "$dest_dir" ]; then
    log_warn "No .serena/memories in $repo_name"
    read -p "  Create directory? [y/N] " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
      mkdir -p "$dest_dir"
      log_info "Created $dest_dir"
    else
      log_warn "Skipping $repo_name"
      return
    fi
  fi

  # Sync each shared memory
  local synced=0
  local skipped=0

  for memory in "${SHARED_MEMORIES[@]}"; do
    local src="$SHARED_MEMORIES_DIR/$memory"
    local dst="$dest_dir/$memory"

    if [ ! -f "$src" ]; then
      log_error "Source not found: $src"
      ((skipped++))
      continue
    fi

    # Check if destination exists and is different
    if [ -f "$dst" ]; then
      if diff -q "$src" "$dst" > /dev/null 2>&1; then
        echo "  ✓ $memory (unchanged)"
        continue
      else
        echo "  → $memory (updated)"
      fi
    else
      echo "  + $memory (new)"
    fi

    cp "$src" "$dst"
    ((synced++))
  done

  log_info "Synced $synced files to $repo_name"
}

main() {
  echo "================================"
  echo "  Saga AI Context Memory Sync"
  echo "================================"

  # Check shared memories directory
  if [ ! -d "$SHARED_MEMORIES_DIR" ]; then
    log_error "Shared memories directory not found: $SHARED_MEMORIES_DIR"
    exit 1
  fi

  # Determine which repos to sync
  local repos=()
  if [ $# -gt 0 ]; then
    repos=("$@")
  else
    repos=("${DEFAULT_REPOS[@]}")
  fi

  log_info "Source: $SHARED_MEMORIES_DIR"
  log_info "Target repos: ${repos[*]}"

  # Sync to each repo
  for repo in "${repos[@]}"; do
    sync_to_repo "$repo"
  done

  echo ""
  echo "================================"
  log_info "Sync complete!"
  echo ""
  echo "Next steps:"
  echo "  1. Review changes in each repo"
  echo "  2. Commit updated memories"
  echo "  3. Push to share with team"
}

main "$@"
