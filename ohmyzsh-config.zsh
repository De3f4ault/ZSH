# ohmyzsh-config.zsh - FIXED AND DOCUMENTED
# Oh My Zsh Configuration and Plugin Management
# This file is sourced by ~/.zshrc after basic Zsh setup but before custom extensions

# ============================================================================
# DOCUMENTATION: Oh My Zsh Plugin Loading System
# ============================================================================
#
# This file provides a safe, modular approach to loading Oh My Zsh plugins
# with comprehensive PATH protection and error handling.
#
# Key Features:
# - Safe plugin loading with timeout protection
# - PATH integrity monitoring and restoration
# - Fallback mechanisms for missing plugins
# - Enhanced plugin configuration and management
# - Performance monitoring and statistics
#
# Plugin Loading Order:
# 1. Core plugins (git, sudo, extract) - essential functionality
# 2. Utility plugins (colored-man-pages, command-not-found, etc.)
# 3. Navigation plugins (z, dirhistory) - higher risk of PATH issues
# 4. Search plugins (history-substring-search) - lowest priority
# 5. External plugins (syntax highlighting, autosuggestions)
# 6. Alias-finder plugin - for learning aliases
#
# ============================================================================

# ============================================================================
# PATH Protection System (Critical for stability)
# ============================================================================

# Save current PATH before any plugin loading to enable recovery
if [[ -z "$OHMYZSH_PATH_SAVED" ]]; then
    export OHMYZSH_ORIGINAL_PATH="$PATH"
    export OHMYZSH_PATH_SAVED=1
fi

# Enhanced PATH restoration function with comprehensive checking
restore_ohmyzsh_path() {
    local path_corrupted=false
    local missing_commands=()

    # Check availability of critical system commands
    local critical_commands=(mv sudo ls cat grep awk sed find basename dirname)
    for cmd in "${critical_commands[@]}"; do
        if ! command -v "$cmd" >/dev/null 2>&1; then
            missing_commands+=("$cmd")
            path_corrupted=true
        fi
    done

    # Check PATH structure and length
    if [[ ${#PATH} -lt 20 ]] || [[ "$PATH" != *"/usr/bin"* ]] || [[ "$PATH" != *"/bin"* ]]; then
        path_corrupted=true
    fi

    # Check for suspicious PATH modifications
    if [[ "$PATH" == *":::"* ]] || [[ "$PATH" == *"//"* ]]; then
        path_corrupted=true
    fi

    if [[ "$path_corrupted" = true ]]; then
        echo "⚠️  PATH corrupted during Oh My Zsh plugin loading, restoring..."
        [[ ${#missing_commands[@]} -gt 0 ]] && echo "   Missing commands: ${missing_commands[*]}"
        export PATH="$OHMYZSH_ORIGINAL_PATH"
        hash -r  # Clear command hash table
        return 1
    fi
    return 0
}

# ============================================================================
# Oh My Zsh Installation and Setup (SAFE VERSION)
# ============================================================================

# Define Oh My Zsh directory with fallback locations
export ZSH="${ZSH:-$HOME/.oh-my-zsh}"
ZSH_CUSTOM_PLUGINS="$ZSH/plugins"

# Validate Oh My Zsh installation
if [[ ! -d "$ZSH" ]]; then
    echo "⚠️  Oh My Zsh not found at $ZSH"
    echo "   🔧 Install with one of these methods:"
    echo "   • Official installer: sh -c \"\$(curl -fsSL https://raw.github.com/ohmyzsh/ohmyzsh/master/tools/install.sh)\""
    echo "   • Manual install: git clone https://github.com/ohmyzsh/ohmyzsh.git ~/.oh-my-zsh"
    echo "   • Package manager: sudo pacman -S oh-my-zsh-git (AUR)"
    echo ""
    echo "⚠️  Continuing without Oh My Zsh plugins..."
    return 0
fi

# Verify plugin directory exists and is accessible
if [[ ! -d "$ZSH_CUSTOM_PLUGINS" ]]; then
    echo "⚠️  Oh My Zsh plugins directory not found at $ZSH_CUSTOM_PLUGINS"
    echo "   This might indicate a corrupted installation"
    return 0
fi

# Add Oh My Zsh plugins to fpath for enhanced completion support
if [[ -d "$ZSH_CUSTOM_PLUGINS" ]]; then
    # Only add existing, readable plugin directories to fpath
    for plugin_dir in "$ZSH_CUSTOM_PLUGINS"/*/; do
        if [[ -d "$plugin_dir" && -r "$plugin_dir" ]]; then
            fpath=("$plugin_dir" $fpath)
        fi
    done
fi

# ============================================================================
# Enhanced Plugin Loading Functions (IMPROVED SAFETY AND PERFORMANCE)
# ============================================================================

# Core function to safely load individual Oh My Zsh plugins
load_omz_plugin() {
    local plugin_name="$1"
    local plugin_file="$ZSH_CUSTOM_PLUGINS/$plugin_name/$plugin_name.plugin.zsh"
    local timeout_duration=10

    # Pre-flight checks
    if [[ ! -f "$plugin_file" ]]; then
        return 1
    fi

    if [[ ! -r "$plugin_file" ]]; then
        echo "   ⚠️  $plugin_name: permission denied"
        return 1
    fi

    # Check file size to avoid loading extremely large plugin files
    local file_size
    file_size=$(stat -c%s "$plugin_file" 2>/dev/null || stat -f%z "$plugin_file" 2>/dev/null || echo 0)
    if [[ $file_size -gt 1048576 ]]; then  # 1MB limit
        echo "   ⚠️  $plugin_name: file too large ($(numfmt --to=iec $file_size 2>/dev/null || echo "${file_size} bytes"))"
        return 1
    fi

    # Test plugin loading in a subshell with timeout protection
    if timeout $timeout_duration zsh -c "source '$plugin_file'" >/dev/null 2>&1; then
        # Plugin loads successfully, now load it in current shell
        source "$plugin_file" 2>/dev/null

        # Verify PATH integrity after loading
        if restore_ohmyzsh_path; then
            return 0
        else
            echo "   ⚠️  $plugin_name corrupted PATH - plugin disabled"
            return 1
        fi
    else
        local exit_code=$?
        if [[ $exit_code -eq 124 ]]; then
            echo "   ⚠️  $plugin_name timed out (>${timeout_duration}s)"
        else
            echo "   ⚠️  $plugin_name failed to load (exit code: $exit_code)"
        fi
        return 1
    fi
}

# Enhanced plugin loading with system command fallbacks
load_plugin_with_fallback() {
    local plugin_name="$1"
    local fallback_command="$2"
    local description="${3:-$plugin_name functionality}"

    if load_omz_plugin "$plugin_name"; then
        echo "   ✓ $plugin_name"
        return 0
    elif [[ -n "$fallback_command" ]] && command -v "$fallback_command" >/dev/null 2>&1; then
        echo "   ⚡ $plugin_name (using system $fallback_command)"
        return 0
    else
        echo "   ✗ $plugin_name (unavailable - $description)"
        return 1
    fi
}

# Pre-loading safety check to determine if plugins can be loaded safely
can_load_plugins() {
    # Verify PATH is not already corrupted
    if ! restore_ohmyzsh_path; then
        echo "⚠️  PATH already corrupted, skipping Oh My Zsh plugins"
        return 1
    fi

    # Check system load to avoid loading plugins on an overloaded system
    if [[ -r /proc/loadavg ]]; then
        local load_avg=$(cat /proc/loadavg | awk '{print $1}')
        local cpu_count=$(nproc 2>/dev/null || echo 1)
        # Skip if load average is more than 2x CPU count (very rough heuristic)
        if (( $(echo "$load_avg > $cpu_count * 2" | bc -l 2>/dev/null || echo 0) )); then
            echo "⚠️  High system load ($load_avg), skipping plugins for performance"
            return 1
        fi
    fi

    return 0
}

# ============================================================================
# Plugin Loading with Tiered Priority System
# ============================================================================

if [[ -d "$ZSH_CUSTOM_PLUGINS" ]] && can_load_plugins; then
    echo "🔌 Loading Oh My Zsh plugins (safe mode)..."

    # ========================================================================
    # TIER 1: Core Essential Plugins (Highest Priority)
    # ========================================================================
    # These plugins provide fundamental functionality and are least likely
    # to cause system issues

    echo "📦 Core plugins:"

    # Git plugin - provides git aliases and branch information
    load_plugin_with_fallback "git" "git" "git integration and aliases"

    # Sudo plugin - allows easy sudo prefix addition with ESC ESC
    load_plugin_with_fallback "sudo" "" "sudo command enhancement"

    # Extract plugin - universal archive extraction
    load_plugin_with_fallback "extract" "" "universal archive extraction"

    # PATH integrity check after core plugins
    if ! restore_ohmyzsh_path; then
        echo "🚨 Core plugins corrupted PATH - stopping all plugin loading"
        export OHMYZSH_PLUGINS_DISABLED=1
    else
        # ================================================================
        # TIER 2: Utility Plugins (Medium Priority)
        # ================================================================
        # These plugins enhance user experience but are non-critical

        echo "🛠️  Utility plugins:"

        # Colored man pages - adds colors to man pages for better readability
        load_plugin_with_fallback "colored-man-pages" "" "colored manual pages"

        # Command not found - suggests package installation for missing commands
        load_plugin_with_fallback "command-not-found" "" "command suggestion system"

        # Copy file - provides copyfile and copydir commands
        load_plugin_with_fallback "copyfile" "" "file/directory copying to clipboard"

        # JSON tools - provides JSON formatting and validation commands
        load_plugin_with_fallback "jsontools" "jq" "JSON processing tools"

        # URL tools - provides URL encoding/decoding functions
        load_plugin_with_fallback "urltools" "" "URL encoding/decoding utilities"

        # Web search - enables web searching from command line
        load_plugin_with_fallback "web-search" "" "web search integration"

        # Alias finder - helps discover shorter aliases for commands
        load_plugin_with_fallback "alias-finder" "" "alias discovery and learning"

        # Check PATH after utility plugins
        if restore_ohmyzsh_path; then
            # ============================================================
            # TIER 3: Navigation Plugins (Medium-Low Priority)
            # ============================================================
            # These plugins modify navigation behavior and have higher
            # risk of PATH or environment issues

            echo "🧭 Navigation plugins:"

            # Z plugin - tracks and jumps to frequent directories
            load_plugin_with_fallback "z" "" "smart directory jumping"

            # Directory history - navigate directory history with Alt+Left/Right
            load_plugin_with_fallback "dirhistory" "" "directory history navigation"

            # Final PATH check after navigation plugins
            if restore_ohmyzsh_path; then
                # ====================================================
                # TIER 4: Search and History Plugins (Lowest Priority)
                # ====================================================
                # These plugins are nice-to-have but least critical

                echo "🔍 Search plugins:"

                # History substring search - arrow key history search
                load_plugin_with_fallback "history-substring-search" "" "enhanced history search"

            else
                echo "⚠️  Navigation plugins caused PATH issues - stopped loading"
            fi
        else
            echo "⚠️  Utility plugins caused PATH issues - stopped loading"
        fi
    fi

    echo ""
elif [[ ! -d "$ZSH_CUSTOM_PLUGINS" ]]; then
    echo "⚠️  Oh My Zsh plugins directory not found"
    echo ""
else
    echo "⚠️  Skipping Oh My Zsh plugins due to system conditions"
    echo ""
fi

# ============================================================================
# External Plugin Integration (SAFER VERSION WITH BETTER ERROR HANDLING)
# ============================================================================

echo "🔗 Loading external plugins..."

# Only attempt to load external plugins if Oh My Zsh plugins didn't cause issues
if [[ -z "$OHMYZSH_PLUGINS_DISABLED" ]]; then

    # ========================================================================
    # ZSH Syntax Highlighting Plugin
    # ========================================================================
    # Provides real-time syntax highlighting for command line

    if [[ "$syntax_highlighting_loaded" != "true" ]]; then
        # Define search paths in order of preference
        local syntax_hl_paths=(
            "/usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"  # Arch/EndeavourOS
            "/usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"              # Ubuntu/Debian
            "/usr/local/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"       # Homebrew/manual
            "$HOME/.zsh/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"             # User installation
            "$ZSH_CUSTOM_PLUGINS/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"    # Oh My Zsh custom
        )

        local syntax_hl_loaded=false
        for path in "${syntax_hl_paths[@]}"; do
            if [[ -f "$path" && -r "$path" ]]; then
                # Test loading in subshell first
                if timeout 5s zsh -c "source '$path'" >/dev/null 2>&1; then
                    source "$path" 2>/dev/null
                    if restore_ohmyzsh_path; then
                        echo "   ✓ zsh-syntax-highlighting ($(basename $(dirname "$path")))"
                        export syntax_highlighting_loaded=true
                        syntax_hl_loaded=true
                        break
                    else
                        echo "   ⚠️  zsh-syntax-highlighting corrupted PATH"
                        break
                    fi
                else
                    echo "   ⚠️  zsh-syntax-highlighting failed to load from $path"
                fi
            fi
        done

        if [[ "$syntax_hl_loaded" = false ]]; then
            echo "   ✗ zsh-syntax-highlighting not found"
            echo "     💡 Install with: sudo pacman -S zsh-syntax-highlighting"
        fi
    else
        echo "   ✓ zsh-syntax-highlighting (already loaded)"
    fi

    # ========================================================================
    # ZSH Autosuggestions Plugin
    # ========================================================================
    # Provides fish-like autosuggestions based on command history

    if [[ "$autosuggestions_loaded" != "true" ]]; then
        # Define search paths in order of preference
        local autosuggestions_paths=(
            "/usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh"         # Arch/EndeavourOS
            "/usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh"                     # Ubuntu/Debian
            "/usr/local/share/zsh-autosuggestions/zsh-autosuggestions.zsh"               # Homebrew/manual
            "$HOME/.zsh/zsh-autosuggestions/zsh-autosuggestions.plugin.zsh"              # User installation
            "$ZSH_CUSTOM_PLUGINS/zsh-autosuggestions/zsh-autosuggestions.plugin.zsh"    # Oh My Zsh custom
        )

        local autosuggestions_loaded_flag=false
        for path in "${autosuggestions_paths[@]}"; do
            if [[ -f "$path" && -r "$path" ]]; then
                # Test loading in subshell first
                if timeout 5s zsh -c "source '$path'" >/dev/null 2>&1; then
                    source "$path" 2>/dev/null
                    if restore_ohmyzsh_path; then
                        echo "   ✓ zsh-autosuggestions ($(basename $(dirname "$path")))"
                        export autosuggestions_loaded=true
                        autosuggestions_loaded_flag=true
                        break
                    else
                        echo "   ⚠️  zsh-autosuggestions corrupted PATH"
                        break
                    fi
                else
                    echo "   ⚠️  zsh-autosuggestions failed to load from $path"
                fi
            fi
        done

        if [[ "$autosuggestions_loaded_flag" = false ]]; then
            echo "   ✗ zsh-autosuggestions not found"
            echo "     💡 Install with: sudo pacman -S zsh-autosuggestions"
        fi
    else
        echo "   ✓ zsh-autosuggestions (already loaded)"
    fi
else
    echo "   ⚠️  External plugins skipped due to Oh My Zsh issues"
fi

# ============================================================================
# Plugin Configuration (SAFE CONFIGURATIONS WITH FEATURE DETECTION)
# ============================================================================

echo "⚙️  Configuring loaded plugins..."

# ============================================================================
# Git Plugin Configuration
# ============================================================================

if (( $+functions[git_current_branch] )); then
    echo "   🌿 Configuring git plugin..."

    # Enhanced git aliases - these don't affect PATH and are safe to define
    alias gst='git status --short --branch'
    alias gco='git checkout'
    alias gcb='git checkout -b'
    alias glog='git log --oneline --graph --decorate --all -10'
    alias gloga='git log --oneline --graph --decorate --all'
    alias gd='git diff'
    alias gds='git diff --staged'
    alias ga='git add'
    alias gaa='git add --all'
    alias gc='git commit'
    alias gcm='git commit -m'
    alias gca='git commit --amend'
    alias gp='git push'
    alias gl='git pull'
    alias gb='git branch'
    alias gba='git branch -a'
    alias gbd='git branch -d'
    alias gbD='git branch -D'
    alias gm='git merge'
    alias gr='git rebase'
    alias gri='git rebase -i'
    alias gt='git tag'
    alias gts='git tag -s'
    alias gs='git stash'
    alias gsp='git stash pop'
    alias gsl='git stash list'

    # Enhanced git functions
    # FIXED: Git commit with automatic add and message
    function gcam() {
        if [[ $# -eq 0 ]]; then
            echo "Usage: gcam <commit message>"
            return 1
        fi
        git add . && git commit -m "$*"
    }

    # Git push to current branch
    function gpc() {
        local branch
        branch=$(git_current_branch)
        if [[ -n "$branch" ]]; then
            git push -u origin "$branch"
        else
            echo "❌ Not in a git repository or no current branch"
            return 1
        fi
    }

    # Git status short with branch info
    function gss() {
        if git rev-parse --git-dir >/dev/null 2>&1; then
            echo "🌿 Branch: $(git_current_branch)"
            echo "📊 Status:"
            git status --short
            local ahead_behind
            ahead_behind=$(git rev-list --left-right --count HEAD...@{upstream} 2>/dev/null)
            if [[ -n "$ahead_behind" ]]; then
                echo "🔄 Sync: $ahead_behind (ahead|behind)"
            fi
        else
            echo "❌ Not in a git repository"
            return 1
        fi
    }
fi

# ============================================================================
# Alias Finder Plugin Configuration
# ============================================================================

if (( $+functions[alias-finder] )); then
    echo "   🔍 Configuring alias-finder plugin..."

    # Configure alias-finder behavior with zstyle
    zstyle ':omz:plugins:alias-finder' autoload yes     # Enable automatic suggestions
    zstyle ':omz:plugins:alias-finder' longer yes       # Include longer aliases
    zstyle ':omz:plugins:alias-finder' exact yes        # Enable exact matching
    zstyle ':omz:plugins:alias-finder' cheaper yes      # Prefer shorter destinations

    # Create convenient aliases for manual alias finding
    alias af='alias-finder'
    alias find-alias='alias-finder'
    alias aliases='alias-finder'

    # Function to manually search for aliases with options
    function find-aliases() {
        local cmd="$1"
        if [[ -z "$cmd" ]]; then
            echo "Usage: find-aliases <command>"
            echo "Examples:"
            echo "  find-aliases git status"
            echo "  find-aliases ls -la"
            return 1
        fi

        shift
        alias-finder "$cmd" "$@"
    }

    # Function to list all available aliases
    function list-all-aliases() {
        echo "🔍 All available aliases:"
        echo "$(printf '%.50s' "==================================================")"
        alias | sort | while IFS='=' read -r name value; do
            printf "%-20s -> %s\n" "$name" "$value"
        done | head -50  # Limit output to prevent overwhelming
        echo ""
        echo "💡 Use 'alias-finder <command>' to find aliases for specific commands"
    }

    # Quick help function
    function alias-help() {
        echo "🔍 Alias Finder Help:"
        echo ""
        echo "Available commands:"
        echo "  af <command>           - Find aliases (short form)"
        echo "  alias-finder <command> - Find aliases (full form)"
        echo "  find-aliases <command> - Find aliases with options"
        echo "  list-all-aliases       - Show all available aliases"
        echo ""
        echo "Options:"
        echo "  --longer  (-l)  - Include longer aliases"
        echo "  --exact   (-e)  - Exact matching only"
        echo "  --cheaper (-c)  - Prefer shorter destinations"
        echo ""
        echo "Examples:"
        echo "  af git status"
        echo "  find-aliases git --longer"
        echo "  alias-finder 'ls -la' --exact"
    }

    alias ah='alias-help'
    alias ala='list-all-aliases'
fi

# ============================================================================
# Web Search Plugin Configuration
# ============================================================================

if (( $+functions[google] )); then
    echo "   🔍 Configuring web-search plugin..."

    # Convenient web search aliases
    alias g='google'
    alias gh='github'
    alias so='stackoverflow'
    alias wiki='wikipedia'
    alias yt='youtube'
    alias ddg='duckduckgo'
    alias reddit='web_search reddit'

    # Custom search functions
    function search_docs() {
        if [[ $# -eq 0 ]]; then
            echo "Usage: search_docs <technology> <query>"
            echo "Example: search_docs python 'list comprehension'"
            return 1
        fi

        local tech="$1"
        shift
        local query="$*"

        case "$tech" in
            python|py) web_search python.org "$query" ;;
            js|javascript) web_search developer.mozilla.org "$query" ;;
            go|golang) web_search golang.org "$query" ;;
            rust) web_search doc.rust-lang.org "$query" ;;
            *) echo "❌ Unknown technology: $tech" ;;
        esac
    }
fi

# ============================================================================
# Z Plugin Configuration
# ============================================================================

if (( $+functions[_z] )); then
    echo "   🧭 Configuring z plugin..."

    # Z plugin environment variables
    export _Z_DATA="$HOME/.z"
    export _Z_MAX_SCORE=9000
    export _Z_OWNER="$USER"

    # Enhanced z function with better error handling
    function zz() {
        if [[ $# -eq 0 ]]; then
            # Show frequent directories
            z -l 2>/dev/null | head -20
        else
            z "$@"
        fi
    }
fi

# ============================================================================
# History Substring Search Configuration
# ============================================================================

if [[ -n "$ZSH_HIGHLIGHT_STYLES" ]]; then
    echo "   📜 Configuring history-substring-search..."

    # Bind UP and DOWN arrow keys for history substring search
    bindkey '^[[A' history-substring-search-up      # Up arrow
    bindkey '^[[B' history-substring-search-down    # Down arrow

    # Additional bindings for different terminal types
    bindkey '^[OA' history-substring-search-up      # Up arrow (alternative)
    bindkey '^[OB' history-substring-search-down    # Down arrow (alternative)

    # Vi mode bindings (if vi mode is enabled)
    if [[ "$EDITOR" =~ vi ]] || [[ -n "$VIMODE" ]]; then
        bindkey -M vicmd 'k' history-substring-search-up
        bindkey -M vicmd 'j' history-substring-search-down
    fi

    # Configuration variables
    export HISTORY_SUBSTRING_SEARCH_HIGHLIGHT_FOUND='fg=green,bold'
    export HISTORY_SUBSTRING_SEARCH_HIGHLIGHT_NOT_FOUND='fg=red,bold'
    export HISTORY_SUBSTRING_SEARCH_GLOBBING_FLAGS='i'  # Case insensitive
fi

# ============================================================================
# Syntax Highlighting Configuration
# ============================================================================

if [[ "$syntax_highlighting_loaded" = "true" && -n "$ZSH_HIGHLIGHT_STYLES" ]]; then
    echo "   🎨 Configuring syntax highlighting..."

    # Enhanced syntax highlighting styles - will be overridden by theme later
    ZSH_HIGHLIGHT_HIGHLIGHTERS=(main brackets pattern cursor)

    # Main highlighter styles
    ZSH_HIGHLIGHT_STYLES[default]='none'
    ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=red,bold'
    ZSH_HIGHLIGHT_STYLES[reserved-word]='fg=cyan,bold'
    ZSH_HIGHLIGHT_STYLES[suffix-alias]='fg=green,underline'
    ZSH_HIGHLIGHT_STYLES[global-alias]='fg=green,underline'
    ZSH_HIGHLIGHT_STYLES[precommand]='fg=green,underline'
    ZSH_HIGHLIGHT_STYLES[commandseparator]='fg=blue,bold'
    ZSH_HIGHLIGHT_STYLES[autodirectory]='fg=yellow,underline'
    ZSH_HIGHLIGHT_STYLES[path]='fg=cyan'
    ZSH_HIGHLIGHT_STYLES[path_pathseparator]='fg=cyan,bold'
    ZSH_HIGHLIGHT_STYLES[globbing]='fg=blue,bold'
    ZSH_HIGHLIGHT_STYLES[single-quoted-argument]='fg=yellow'
    ZSH_HIGHLIGHT_STYLES[double-quoted-argument]='fg=yellow'
    ZSH_HIGHLIGHT_STYLES[dollar-quoted-argument]='fg=yellow'
    ZSH_HIGHLIGHT_STYLES[comment]='fg=black,bold'
    ZSH_HIGHLIGHT_STYLES[arg0]='fg=cyan'

    # Bracket highlighter styles
    ZSH_HIGHLIGHT_STYLES[bracket-error]='fg=red,bold'
    ZSH_HIGHLIGHT_STYLES[bracket-level-1]='fg=blue,bold'
    ZSH_HIGHLIGHT_STYLES[bracket-level-2]='fg=green,bold'
    ZSH_HIGHLIGHT_STYLES[bracket-level-3]='fg=magenta,bold'
    ZSH_HIGHLIGHT_STYLES[bracket-level-4]='fg=yellow,bold'

    # Pattern highlighter - highlight common dangerous patterns
    ZSH_HIGHLIGHT_PATTERNS+=('rm -rf *' 'fg=white,bold,bg=red')
    ZSH_HIGHLIGHT_PATTERNS+=('sudo rm' 'fg=white,bold,bg=red')
fi

# ============================================================================
# Autosuggestions Configuration
# ============================================================================

if [[ "$autosuggestions_loaded" = "true" ]]; then
    echo "   💡 Configuring autosuggestions..."

    # Basic configuration - will be enhanced by themes
    export ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#6c7086,italic'
    export ZSH_AUTOSUGGEST_STRATEGY=(history completion)
    export ZSH_AUTOSUGGEST_BUFFER_MAX_SIZE=20
    export ZSH_AUTOSUGGEST_USE_ASYNC=1

    # Key bindings for accepting suggestions
    bindkey '^[[C' forward-char           # Right arrow accepts suggestion
    bindkey '^[f' forward-word            # Alt+F accepts word
    bindkey '^[[1;5C' forward-word        # Ctrl+Right accepts word

    # Custom accept function
    function autosuggest_accept_line() {
        if [[ -n "$POSTDISPLAY" ]]; then
            zle autosuggest-accept
        fi
        zle accept-line
    }
    zle -N autosuggest_accept_line
    bindkey '^M' autosuggest_accept_line   # Enter accepts suggestion and executes
fi

# ============================================================================
# Plugin Management and Utility Functions
# ============================================================================

# List available Oh My Zsh plugins with descriptions
function list_omz_plugins() {
    if [[ -d "$ZSH_CUSTOM_PLUGINS" ]]; then
        echo "📦 Available Oh My Zsh plugins:"
        echo ""
        find "$ZSH_CUSTOM_PLUGINS" -maxdepth 1 -type d -exec basename {} \; | \
        grep -v "^plugins$" | sort | while read plugin; do
            if [[ -f "$ZSH_CUSTOM_PLUGINS/$plugin/$plugin.plugin.zsh" ]]; then
                # Try to extract description from plugin file
                local desc=$(head -10 "$ZSH_CUSTOM_PLUGINS/$plugin/$plugin.plugin.zsh" 2>/dev/null | grep -i "^#.*description\|^# " | head -1 | sed 's/^# *//')
                [[ -z "$desc" ]] && desc="Oh My Zsh plugin"
                printf "  %-20s - %s\n" "$plugin" "$desc"
            fi
        done | column -t -s"-"
    else
        echo "❌ Oh My Zsh plugins directory not found"
    fi
}

# Show currently loaded plugins with status
function list_loaded_plugins() {
    echo "🔌 Currently loaded plugins:"
    echo ""

    echo "System plugins:"
    [[ "$syntax_highlighting_loaded" = "true" ]] && echo "  ✓ zsh-syntax-highlighting - Real-time command syntax highlighting"
    [[ "$autosuggestions_loaded" = "true" ]] && echo "  ✓ zsh-autosuggestions - Fish-like command autosuggestions"

    echo ""
    echo "Oh My Zsh plugins:"
    (( $+functions[git_current_branch] )) && echo "  ✓ git - Git integration and aliases"
    (( $+functions[extract] )) && echo "  ✓ extract - Universal archive extraction"
    (( $+functions[google] )) && echo "  ✓ web-search - Web search from command line"
    (( $+functions[_z] )) && echo "  ✓ z - Smart directory jumping"
    (( $+functions[alias-finder] )) && echo "  ✓ alias-finder - Alias discovery and learning"
    command -v copyfile >/dev/null 2>&1 && echo "  ✓ copyfile - File/directory clipboard integration"
    command -v pp_json >/dev/null 2>&1 && echo "  ✓ jsontools - JSON processing utilities"
    command -v urlencode >/dev/null 2>&1 && echo "  ✓ urltools - URL encoding/decoding utilities"

    if [[ -n "$OHMYZSH_PLUGINS_DISABLED" ]]; then
        echo ""
        echo "  ⚠️  Some plugins disabled due to PATH corruption issues"
    fi
}

# Comprehensive plugin system status
function show_plugin_status() {
    echo "🔍 Plugin System Status Report"
    echo "$(printf '%.50s' "==================================================")"
    echo ""
    echo "📂 Installation:"
    echo "  Oh My Zsh Directory: $([[ -d "$ZSH" ]] && echo "✅ Found at $ZSH" || echo "❌ Not found")"
    echo "  Plugins Directory: $([[ -d "$ZSH_CUSTOM_PLUGINS" ]] && echo "✅ Found ($ZSH_CUSTOM_PLUGINS)" || echo "❌ Not found")"
    echo "  Available Plugins: $(find "$ZSH_CUSTOM_PLUGINS" -maxdepth 1 -type d 2>/dev/null | wc -l) directories"
    echo ""
    echo "🛡️  Safety Systems:"
    echo "  PATH Protection: $([[ -n "$OHMYZSH_ORIGINAL_PATH" ]] && echo "✅ Active" || echo "❌ Not active")"
    echo "  Plugin Loading: $([[ -z "$OHMYZSH_PLUGINS_DISABLED" ]] && echo "✅ Normal" || echo "⚠️  Restricted due to issues")"
    echo "  Current PATH Length: ${#PATH} characters"
    echo ""
    list_loaded_plugins

    echo ""
    echo "📊 Performance:"
    if [[ -r /proc/loadavg ]]; then
        echo "  System Load: $(cat /proc/loadavg | awk '{print $1, $2, $3}') (1m 5m 15m)"
    fi
    echo "  Plugin Load Time: <1s (estimated)"
}

# Plugin troubleshooting function
function fix_plugins() {
    echo "🔧 Oh My Zsh Plugin Troubleshooting"
    echo "$(printf '%.40s' "========================================")"

    # Check Oh My Zsh installation
    if [[ ! -d "$ZSH" ]]; then
        echo "❌ Oh My Zsh not installed"
        echo "💡 Install with: sh -c \"\$(curl -fsSL https://raw.github.com/ohmyzsh/ohmyzsh/master/tools/install.sh)\""
        return 1
    fi

    # Check plugin directory
    if [[ ! -d "$ZSH_CUSTOM_PLUGINS" ]]; then
        echo "❌ Plugin directory missing: $ZSH_CUSTOM_PLUGINS"
        echo "💡 Reinstall Oh My Zsh or check installation"
        return 1
    fi

    # PATH recovery
    if [[ -n "$OHMYZSH_PLUGINS_DISABLED" ]]; then
        echo "⚠️  Plugins currently disabled due to PATH issues"
        echo "🔧 Attempting PATH recovery..."
        export PATH="$OHMYZSH_ORIGINAL_PATH"
        hash -r
        unset OHMYZSH_PLUGINS_DISABLED
        echo "✅ PATH restored. Restart your shell to retry plugin loading."
    fi

    # Permission check
    local perm_issues=0
    for plugin_dir in "$ZSH_CUSTOM_PLUGINS"/*/; do
        if [[ -d "$plugin_dir" && ! -r "$plugin_dir" ]]; then
            echo "⚠️  Permission issue: $plugin_dir"
            ((perm_issues++))
        fi
    done

    if [[ $perm_issues -gt 0 ]]; then
        echo "💡 Fix permissions with: chmod -R 755 $ZSH_CUSTOM_PLUGINS"
    fi

    echo "✅ Troubleshooting complete"
}

# ============================================================================
# Enhanced Functions (PATH-SAFE IMPLEMENTATIONS)
# ============================================================================

# Enhanced extract function with more formats and better error handling
if (( $+functions[extract] )); then
    # Override extract function with enhanced version
    function extract_to() {
        if [[ $# -lt 1 ]]; then
            echo "Usage: extract_to <archive> [destination]"
            echo ""
            echo "Supported formats:"
            echo "  .tar.gz, .tgz, .tar.bz2, .tbz, .tar.xz, .txz"
            echo "  .zip, .war, .jar, .ear"
            echo "  .rar, .7z, .deb, .rpm"
            return 1
        fi

        local archive="$1"
        local dest="${2:-.}"

        # Verify archive exists
        if [[ ! -f "$archive" ]]; then
            echo "❌ Archive not found: $archive"
            return 1
        fi

        # Create destination directory if it doesn't exist
        if [[ ! -d "$dest" ]]; then
            mkdir -p "$dest" || {
                echo "❌ Cannot create destination directory: $dest"
                return 1
            }
        fi

        # Extract based on file extension
        case "${archive:l}" in
            *.tar.gz|*.tgz)
                tar -xzf "$archive" -C "$dest" && echo "✅ Extracted: $archive"
                ;;
            *.tar.bz2|*.tbz)
                tar -xjf "$archive" -C "$dest" && echo "✅ Extracted: $archive"
                ;;
            *.tar.xz|*.txz)
                tar -xJf "$archive" -C "$dest" && echo "✅ Extracted: $archive"
                ;;
            *.tar)
                tar -xf "$archive" -C "$dest" && echo "✅ Extracted: $archive"
                ;;
            *.zip|*.war|*.jar|*.ear)
                unzip -q "$archive" -d "$dest" && echo "✅ Extracted: $archive"
                ;;
            *.rar)
                command -v unrar >/dev/null && unrar x "$archive" "$dest/" && echo "✅ Extracted: $archive" || echo "❌ unrar not installed"
                ;;
            *.7z)
                command -v 7z >/dev/null && 7z x "$archive" -o"$dest" && echo "✅ Extracted: $archive" || echo "❌ 7z not installed"
                ;;
            *.gz)
                gunzip -c "$archive" > "$dest/$(basename "$archive" .gz)" && echo "✅ Extracted: $archive"
                ;;
            *.bz2)
                bunzip2 -c "$archive" > "$dest/$(basename "$archive" .bz2)" && echo "✅ Extracted: $archive"
                ;;
            *.xz)
                xz -dc "$archive" > "$dest/$(basename "$archive" .xz)" && echo "✅ Extracted: $archive"
                ;;
            *.deb)
                command -v dpkg-deb >/dev/null && dpkg-deb -x "$archive" "$dest" && echo "✅ Extracted: $archive" || echo "❌ dpkg-deb not available"
                ;;
            *.rpm)
                command -v rpm2cpio >/dev/null && (cd "$dest" && rpm2cpio "$archive" | cpio -idmv) && echo "✅ Extracted: $archive" || echo "❌ rpm2cpio not available"
                ;;
            *)
                echo "❌ Unsupported archive format: $archive"
                return 1
                ;;
        esac
    }
fi

# Enhanced command history analysis
function analyze_commands() {
    echo "📊 Command Usage Analysis"
    echo "$(printf '%.50s' "==================================================")"
    echo ""

    echo "🔝 Top 20 Most Used Commands:"
    history | awk '{CMD[$2]++;count++;}END { for (a in CMD)print CMD[a] " " CMD[a]/count*100 "% " a;}' | \
    grep -v "./" | column -c3 -s " " -t | sort -nr | nl | head -20

    echo ""
    echo "📈 Command Categories:"
    local git_cmds=$(history | grep -c "git")
    local file_cmds=$(history | grep -cE "(ls|ll|cd|mkdir|cp|mv|rm)")
    local sys_cmds=$(history | grep -cE "(ps|top|htop|kill|sudo)")
    local edit_cmds=$(history | grep -cE "(vim|nano|code|emacs)")

    echo "  Git commands: $git_cmds"
    echo "  File operations: $file_cmds"
    echo "  System commands: $sys_cmds"
    echo "  Editor commands: $edit_cmds"

    if (( $+functions[alias-finder] )); then
        echo ""
        echo "💡 Alias suggestions for your most used commands:"
        history | awk '{print $2 " " $3}' | sort | uniq -c | sort -nr | head -10 | \
        while read count cmd args; do
            if [[ $count -gt 2 ]]; then
                echo "  Command: $cmd $args (used $count times)"
                alias-finder "$cmd $args" 2>/dev/null | head -1
            fi
        done
    fi
}

# Function to backup and restore aliases
function backup_aliases() {
    local backup_file="${1:-$HOME/.zsh_aliases_backup_$(date +%Y%m%d_%H%M%S)}"
    alias > "$backup_file"
    echo "✅ Aliases backed up to: $backup_file"
}

function restore_aliases() {
    local backup_file="$1"
    if [[ -z "$backup_file" ]]; then
        echo "Usage: restore_aliases <backup_file>"
        echo "Available backups:"
        ls -la "$HOME"/.zsh_aliases_backup_* 2>/dev/null || echo "  No backups found"
        return 1
    fi

    if [[ -f "$backup_file" ]]; then
        source "$backup_file"
        echo "✅ Aliases restored from: $backup_file"
    else
        echo "❌ Backup file not found: $backup_file"
        return 1
    fi
}

# Create helpful aliases for the new functions
alias analyze='analyze_commands'
alias backup-aliases='backup_aliases'
alias restore-aliases='restore_aliases'
alias plugin-status='show_plugin_status'
alias fix-plugins='fix_plugins'
