# ~/.zshrc - Enhanced Zsh Configuration File (FIXED VERSION)
# Clean, modular setup with proper load order and PATH protection
# Optimized for performance and modern development workflow

# ============================================================================
# CRITICAL: PATH Configuration (Must be FIRST - before any other config)
# ============================================================================

# Force correct PATH to prevent corruption during plugin loading
export PATH="/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"

# Add user-specific paths if they exist
[[ -d "$HOME/.local/bin" ]] && export PATH="$HOME/.local/bin:$PATH"
[[ -d "$HOME/bin" ]] && export PATH="$HOME/bin:$PATH"

# Add common additional paths
[[ -d "/usr/games" ]] && export PATH="$PATH:/usr/games"
[[ -d "/usr/local/games" ]] && export PATH="$PATH:/usr/local/games"

# Development tools (if they exist)
[[ -d "/usr/local/go/bin" ]] && export PATH="$PATH:/usr/local/go/bin"
[[ -d "$HOME/.cargo/bin" ]] && export PATH="$PATH:$HOME/.cargo/bin"
[[ -d "$HOME/.npm-global/bin" ]] && export PATH="$PATH:$HOME/.npm-global/bin"

# Package manager paths
[[ -d "/snap/bin" ]] && export PATH="$PATH:/snap/bin"
[[ -d "/var/lib/flatpak/exports/bin" ]] && export PATH="$PATH:/var/lib/flatpak/exports/bin"
[[ -d "$HOME/.local/share/flatpak/exports/bin" ]] && export PATH="$PATH:$HOME/.local/share/flatpak/exports/bin"

# Clear command hash to ensure fresh lookups
hash -r

# Emergency recovery alias (always available)
alias fixpath='export PATH="/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"; hash -r; echo "✅ PATH emergency fix applied"'

# ============================================================================
# PATH Protection Functions
# ============================================================================

# PATH protection function - ensures basic commands are always available
protect_path() {
    if ! command -v mv >/dev/null 2>&1 || ! command -v sudo >/dev/null 2>&1; then
        echo "🚨 CRITICAL: Basic commands missing, restoring PATH!"
        export PATH="/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"
        [[ -d "$HOME/.local/bin" ]] && export PATH="$HOME/.local/bin:$PATH"
        [[ -d "$HOME/bin" ]] && export PATH="$HOME/bin:$PATH"
        hash -r
        return 1
    fi
    return 0
}

# Verify critical commands are available at startup
if ! protect_path; then
    echo "Current PATH: $PATH"
    export ZSHRC_SAFE_MODE=1
fi

# ============================================================================
# Core Zsh Settings (Kali-style base with improvements)
# ============================================================================

# Directory and navigation options
setopt autocd              # change directory just by typing its name
setopt autopushd           # automatically push directories to stack
setopt pushdignoredups     # ignore duplicate directories in stack
setopt pushdminus          # use - instead of + for directory stack

# Interactive and completion options
setopt interactivecomments # allow comments in interactive mode
setopt magicequalsubst     # enable filename expansion for arguments of the form 'anything=expression'
setopt nonomatch           # hide error message if there is no match for the pattern
setopt notify              # report the status of background jobs immediately
setopt numericglobsort     # sort filenames numerically when it makes sense
setopt promptsubst         # enable command substitution in prompt

# Remove slash from WORDCHARS for better word navigation
WORDCHARS=${WORDCHARS//\/}

# Hide EOL sign ('%')
PROMPT_EOL_MARK=""

# ============================================================================
# Key Bindings (Enhanced Emacs-style)
# ============================================================================

# Configure key bindings - use emacs mode
bindkey -e

# Basic navigation and editing
bindkey ' ' magic-space                           # do history expansion on space
bindkey '^U' backward-kill-line                   # ctrl + U - kill to beginning of line
bindkey '^K' kill-line                            # ctrl + K - kill to end of line
bindkey '^[[3;5~' kill-word                       # ctrl + Delete - kill word forward
bindkey '^[[3~' delete-char                       # Delete key
bindkey '^[[1;5C' forward-word                    # ctrl + Right Arrow
bindkey '^[[1;5D' backward-word                   # ctrl + Left Arrow
bindkey '^[[5~' beginning-of-buffer-or-history    # Page Up
bindkey '^[[6~' end-of-buffer-or-history          # Page Down
bindkey '^[[H' beginning-of-line                  # Home key
bindkey '^[[F' end-of-line                        # End key
bindkey '^[[Z' undo                               # Shift + Tab - undo last action

# Advanced navigation
bindkey '^R' history-incremental-search-backward  # ctrl + R - reverse history search
bindkey '^S' history-incremental-search-forward   # ctrl + S - forward history search

# NOTE: FZF key bindings will be set up after custom extensions load

# ============================================================================
# ENHANCED COMPLETION SYSTEM (2025 OPTIMIZED)
# ============================================================================

echo "⚡ Initializing enhanced completion system..."

# Create completion cache directory with proper structure
export ZSH_COMPDUMP_DIR="${XDG_CACHE_HOME:-$HOME/.cache}/zsh"
export ZSH_COMPDUMP="$ZSH_COMPDUMP_DIR/zcompdump-${ZSH_VERSION}"
export ZSH_COMPCACHE="$ZSH_COMPDUMP_DIR/zcompcache"

# Ensure cache directories exist
[[ ! -d "$ZSH_COMPDUMP_DIR" ]] && mkdir -p "$ZSH_COMPDUMP_DIR"
[[ ! -d "$ZSH_COMPCACHE" ]] && mkdir -p "$ZSH_COMPCACHE"

# Intelligent completion initialization function
_init_completion_system() {
    local compdump="$ZSH_COMPDUMP"
    local compdump_zwc="${compdump}.zwc"
    local rebuild_cache=false

    # Check if cache files exist
    if [[ ! -f "$compdump" ]] || [[ ! -f "$compdump_zwc" ]]; then
        rebuild_cache=true
        echo "   🔄 Building completion cache (first time)..."
    else
        # Check if cache is older than 24 hours or system functions are newer
        if [[ "$compdump" -ot /usr/share/zsh/*/functions(#qN[1]) ]] || \
           [[ $(find "$compdump" -mtime +1 -print 2>/dev/null) ]]; then
            rebuild_cache=true
            echo "   🔄 Refreshing completion cache (daily update)..."
        fi
    fi

    # Load completion system
    autoload -Uz compinit

    if [[ "$rebuild_cache" == true ]]; then
        # Full initialization with cache rebuild
        compinit -d "$compdump"
        # Compile for faster loading
        if [[ -f "$compdump" && ( ! -f "$compdump_zwc" || "$compdump" -nt "$compdump_zwc" ) ]]; then
            echo "   ⚡ Compiling completion cache for faster loading..."
            zcompile "$compdump"
        fi
        # Clean old cache files
        find "$ZSH_COMPDUMP_DIR" -name "zcompdump*" -mtime +7 -delete 2>/dev/null
    else
        # Quick load without security check
        compinit -C -d "$compdump"
    fi
}

# Initialize completion system
_init_completion_system

# ============================================================================
# Advanced Completion Configuration
# ============================================================================

# Cache configuration
zstyle ':completion:*' use-cache yes
zstyle ':completion:*' cache-path "$ZSH_COMPCACHE"

# Matching configuration - case insensitive, partial matching
zstyle ':completion:*' matcher-list 'm:{[:lower:][:upper:]}={[:upper:][:lower:]}' 'r:|[._-]=* r:|=*' 'l:|=* r:|=*'

# Menu configuration
zstyle ':completion:*' menu select=2
zstyle ':completion:*:*:*:*:*' menu select

# Display configuration
zstyle ':completion:*' auto-description 'specify: %d'
zstyle ':completion:*' completer _expand _complete _correct _approximate
zstyle ':completion:*' format $'\n%F{blue}%B▶ %d%b%f'
zstyle ':completion:*' group-name ''
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*' verbose true

# Directory completion enhancements
zstyle ':completion:*:*:cd:*' tag-order local-directories directory-stack path-directories
zstyle ':completion:*:*:cd:*:directory-stack' menu yes select
zstyle ':completion:*:-tilde-:*' group-order 'named-directories' 'path-directories' 'expand'
zstyle ':completion:*' squeeze-slashes true

# Process completion configuration
zstyle ':completion:*:*:*:*:processes' command "ps -u $USER -o pid,user,comm,cmd -w -w"
zstyle ':completion:*:*:kill:*:processes' list-colors '=(#b) #([0-9]#) ([0-9a-z-]#)*=01;34=0=01'
zstyle ':completion:*:*:kill:*' menu yes select
zstyle ':completion:*:*:killall:*' menu yes select
zstyle ':completion:*:kill:*' force-list always

# SSH/SCP host completion
zstyle ':completion:*:(ssh|scp|rsync):*' tag-order 'hosts:-host:host hosts:-domain:domain hosts:-ipaddr:ip\ address *'
zstyle ':completion:*:(scp|rsync):*' tag-order files all-files hosts-domain hosts-host hosts-ipaddr
zstyle ':completion:*:(ssh|scp|rsync):*:hosts-host' ignored-patterns '*(.|:)*' loopback ip6-loopback localhost ip6-localhost broadcasthost
zstyle ':completion:*:(ssh|scp|rsync):*:hosts-domain' ignored-patterns '<->.<->.<->.<->' '^[-[:alnum:]]##(.[-[:alnum:]]##)##' '*@*'
zstyle ':completion:*:(ssh|scp|rsync):*:hosts-ipaddr' ignored-patterns '^(<->.<->.<->.<->|(|::)([[:xdigit:].]##:(#c,2))##(|%*))' '127.0.0.<->' '255.255.255.255' '::1' 'fe80::*'

# File completion - ignore common artifacts
zstyle ':completion:*:*:*:*' ignored-patterns '*.zwc' '*~' '*.pyc' '*.pyo' '*.o' '*.so' '*.class' '*.DS_Store' '.git' '.svn' 'CVS'

# ============================================================================
# History Configuration (Enhanced)
# ============================================================================

HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000

# History options
setopt hist_expire_dups_first # delete duplicates first when HISTFILE size exceeds HISTSIZE
setopt hist_ignore_dups       # ignore duplicated commands history list
setopt hist_ignore_space      # ignore commands that start with space
setopt hist_verify            # show command with history expansion to user before running it
setopt hist_reduce_blanks     # remove superfluous blanks from history
setopt share_history          # share history between sessions
setopt append_history         # append to history file
setopt inc_append_history     # add to history immediately

# History alias
alias history="history 0"

# ============================================================================
# Time Format for Command Execution
# ============================================================================

TIMEFMT=$'\nreal\t%E\nuser\t%U\nsys\t%S\ncpu\t%P'

# ============================================================================
# Environment Detection
# ============================================================================

# Check for chroot environment
if [ -z "${debian_chroot:-}" ] && [ -r /etc/debian_chroot ]; then
    debian_chroot=$(cat /etc/debian_chroot)
elif [ -z "${debian_chroot:-}" ] && [ -r /etc/arch-chroot ]; then
    debian_chroot=$(cat /etc/arch-chroot)
fi

# Color prompt detection
case "$TERM" in
    xterm-color|*-256color) color_prompt=yes;;
esac

force_color_prompt=yes

if [ -n "$force_color_prompt" ]; then
    if [ -x /usr/bin/tput ] && tput setaf 1 >&/dev/null; then
        color_prompt=yes
    else
        color_prompt=
    fi
fi

# ============================================================================
# Basic Prompt Configuration (Enhanced Version Loaded Later)
# ============================================================================

# FIXED: Configure prompt function with proper escaping
configure_prompt() {
    local prompt_symbol='㉿'

    case "$PROMPT_ALTERNATIVE" in
        twoline)
            # Two-line prompt with enhanced styling
            PROMPT=$'%F{blue}┌──${debian_chroot:+($debian_chroot)─}${VIRTUAL_ENV:+($(basename $VIRTUAL_ENV))─}(%B%F{green}%n'$prompt_symbol$'%m%b%F{blue})-[%B%F{cyan}%(6~.%-1~/…/%4~.%5~)%b%F{blue}]\n└─%B%(#.%F{red}#.%F{blue}$)%b%f '
            ;;
        oneline)
            # Single line prompt
            PROMPT=$'${debian_chroot:+($debian_chroot)}${VIRTUAL_ENV:+($(basename $VIRTUAL_ENV))}%B%F{green}%n@%m%b%f:%B%F{blue}%~%b%f%(#.#.$) '
            RPROMPT=
            ;;
        backtrack)
            # Backtrack/Kali style prompt
            PROMPT=$'${debian_chroot:+($debian_chroot)}${VIRTUAL_ENV:+($(basename $VIRTUAL_ENV))}%B%F{red}%n@%m%b%f:%B%F{blue}%~%b%f%(#.#.$) '
            RPROMPT=
            ;;
    esac
}

# Set default prompt style
PROMPT_ALTERNATIVE=twoline
NEWLINE_BEFORE_PROMPT=yes

# Apply color prompt
if [ "$color_prompt" = yes ]; then
    VIRTUAL_ENV_DISABLE_PROMPT=1
    configure_prompt
else
    PROMPT='${debian_chroot:+($debian_chroot)}%n@%m:%~%(#.#.$) '
fi
unset color_prompt force_color_prompt

# ============================================================================
# Prompt Toggle Function (PROPERLY REGISTERED)
# ============================================================================

toggle_oneline_prompt(){
    if [ "$PROMPT_ALTERNATIVE" = oneline ]; then
        PROMPT_ALTERNATIVE=twoline
    else
        PROMPT_ALTERNATIVE=oneline
    fi
    configure_prompt
    zle reset-prompt
}
zle -N toggle_oneline_prompt
bindkey '^P' toggle_oneline_prompt

# ============================================================================
# Terminal Title Configuration
# ============================================================================

case "$TERM" in
xterm*|rxvt*|Eterm|aterm|kterm|gnome*|alacritty)
    TERM_TITLE=$'\e]0;${debian_chroot:+($debian_chroot)}${VIRTUAL_ENV:+($(basename $VIRTUAL_ENV))}%n@%m: %~\a'
    ;;
*)
    ;;
esac

# Precmd function for terminal title and newline
precmd() {
    # Update terminal title
    print -Pnr -- "$TERM_TITLE"

    # Add newline before prompt if configured
    if [ "$NEWLINE_BEFORE_PROMPT" = yes ]; then
        if [ -z "$_NEW_LINE_BEFORE_PROMPT" ]; then
            _NEW_LINE_BEFORE_PROMPT=1
        else
            print ""
        fi
    fi
}

# ============================================================================
# Colors and Basic Aliases
# ============================================================================

# Set up colors for ls and other commands
if [ -x /usr/bin/dircolors ]; then
    test -r ~/.dircolors && eval "$(dircolors -b ~/.dircolors)" || eval "$(dircolors -b)"
    export LS_COLORS="$LS_COLORS:ow=30;44:"

    # Colored aliases
    alias ls='ls --color=auto'
    alias grep='grep --color=auto'
    alias fgrep='fgrep --color=auto'
    alias egrep='egrep --color=auto'
    alias diff='diff --color=auto'
    alias ip='ip --color=auto'

    # Less with colors
    export LESS_TERMCAP_mb=$'\E[1;31m'     # begin blink
    export LESS_TERMCAP_md=$'\E[1;36m'     # begin bold
    export LESS_TERMCAP_me=$'\E[0m'        # reset bold/blink
    export LESS_TERMCAP_so=$'\E[01;33m'    # begin reverse video
    export LESS_TERMCAP_se=$'\E[0m'        # reset reverse video
    export LESS_TERMCAP_us=$'\E[1;32m'     # begin underline
    export LESS_TERMCAP_ue=$'\E[0m'        # reset underline

    # Completion colors
    zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
    zstyle ':completion:*:*:kill:*:processes' list-colors '=(#b) #([0-9]#)*=0=01;31'
fi

# Basic aliases
alias ll='ls -l'
alias la='ls -A'
alias l='ls -CF'

# ============================================================================
# System Plugin Integration (SAFE LOADING)
# ============================================================================

# Load zsh-syntax-highlighting safely
if [[ -z "$syntax_highlighting_loaded" ]]; then
    syntax_highlighting_loaded=false
    for path in \
        "/usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" \
        "/usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" \
        "/usr/local/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"; do
        if [[ -f "$path" && "$syntax_highlighting_loaded" = false ]]; then
            source "$path" && syntax_highlighting_loaded=true
            protect_path # Verify PATH after loading
            [[ "$syntax_highlighting_loaded" = true ]] && break
        fi
    done
fi

# Load zsh-autosuggestions safely
if [[ -z "$autosuggestions_loaded" ]]; then
    autosuggestions_loaded=false
    for path in \
        "/usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh" \
        "/usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh" \
        "/usr/local/share/zsh-autosuggestions/zsh-autosuggestions.zsh"; do
        if [[ -f "$path" && "$autosuggestions_loaded" = false ]]; then
            source "$path" && autosuggestions_loaded=true
            protect_path # Verify PATH after loading
            [[ "$autosuggestions_loaded" = true ]] && break
        fi
    done
fi

# Configure syntax highlighting (if loaded)
if [[ "$syntax_highlighting_loaded" = true ]]; then
    ZSH_HIGHLIGHT_HIGHLIGHTERS=(main brackets pattern)
    ZSH_HIGHLIGHT_STYLES[default]='none'
    ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=red,bold'
    ZSH_HIGHLIGHT_STYLES[reserved-word]='fg=cyan,bold'
    ZSH_HIGHLIGHT_STYLES[precommand]='fg=green,underline'
    ZSH_HIGHLIGHT_STYLES[path]='fg=cyan'
    ZSH_HIGHLIGHT_STYLES[globbing]='fg=blue,bold'
    ZSH_HIGHLIGHT_STYLES[single-quoted-argument]='fg=yellow'
    ZSH_HIGHLIGHT_STYLES[double-quoted-argument]='fg=yellow'
    ZSH_HIGHLIGHT_STYLES[comment]='fg=black,bold'
    ZSH_HIGHLIGHT_STYLES[arg0]='fg=cyan'
fi

# Configure autosuggestions (if loaded)
if [[ "$autosuggestions_loaded" = true ]]; then
    export ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#6c7086,italic'
    bindkey '^[[C' forward-char    # Right arrow accepts suggestion
    bindkey '^[f' forward-word     # Alt+F accepts word
fi

# Load command-not-found
if [[ -f /usr/share/doc/pkgfile/command-not-found.zsh ]]; then
    source /usr/share/doc/pkgfile/command-not-found.zsh
elif [[ -f /etc/zsh_command_not_found ]]; then
    source /etc/zsh_command_not_found
fi

# ============================================================================
# Completion Management Functions
# ============================================================================

show_completion_stats() {
    echo "📊 Completion System Statistics:"
    echo "   Cache Directory: $ZSH_COMPDUMP_DIR"
    echo "   Dump File: $ZSH_COMPDUMP"
    echo "   Cache Status: $([ -f "$ZSH_COMPDUMP" ] && echo "✅ Active" || echo "❌ Missing")"
    echo "   Compiled: $([ -f "${ZSH_COMPDUMP}.zwc" ] && echo "✅ Yes" || echo "❌ No")"

    if [[ -f "$ZSH_COMPDUMP" ]]; then
        echo "   Cache Age: $(( ($(date +%s) - $(stat -f %m "$ZSH_COMPDUMP" 2>/dev/null || stat -c %Y "$ZSH_COMPDUMP")) / 3600 )) hours"
        echo "   Cache Size: $(du -h "$ZSH_COMPDUMP" 2>/dev/null | cut -f1)"
    fi
    echo "   Completion Functions: $(print -l ${(k)_comps} | wc -l)"
}

rebuild_completion_cache() {
    echo "🔄 Rebuilding completion cache..."
    rm -f "$ZSH_COMPDUMP"* 2>/dev/null
    autoload -U compinit && compinit -d "$ZSH_COMPDUMP"
    [[ -f "$ZSH_COMPDUMP" ]] && zcompile "$ZSH_COMPDUMP"
    echo "✅ Completion cache rebuilt"
    show_completion_stats
}

# Management aliases
alias compstats='show_completion_stats'
alias compreset='rebuild_completion_cache'
alias fixpath='export PATH="/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"; [[ -d "$HOME/.local/bin" ]] && export PATH="$HOME/.local/bin:$PATH"; [[ -d "$HOME/bin" ]] && export PATH="$HOME/bin:$PATH"; hash -r; echo "✅ PATH emergency fix applied"'

# ============================================================================
# FZF Key Bindings Setup Function (Called After Extensions Load)
# ============================================================================

setup_fzf_bindings() {
    local bindings_set=0

    # Check if functions exist and are registered as widgets before binding
    if (( $+functions[fzf_edit] )) && zle -l | grep -q '^fzf_edit$'; then
        bindkey '^[f' fzf_edit
        ((bindings_set++))
    fi

    if (( $+functions[fzf_dirs] )) && zle -l | grep -q '^fzf_dirs$'; then
        bindkey '^[d' fzf_dirs
        ((bindings_set++))
    fi

    if (( $+functions[fzf_live_grep] )) && zle -l | grep -q '^fzf_live_grep$'; then
        bindkey '^[g' fzf_live_grep
        ((bindings_set++))
    fi

    if (( $+functions[fzf_git_branch] )) && zle -l | grep -q '^fzf_git_branch$'; then
        bindkey '^[b' fzf_git_branch
        ((bindings_set++))
    fi

    if (( $+functions[fzf_history_enhanced] )) && zle -l | grep -q '^fzf_history_enhanced$'; then
        bindkey '^[h' fzf_history_enhanced
        ((bindings_set++))
    fi

    if (( $+functions[fzf_processes] )) && zle -l | grep -q '^fzf_processes$'; then
        bindkey '^[k' fzf_processes
        ((bindings_set++))
    fi

    if (( $+functions[fzf_env_vars] )) && zle -l | grep -q '^fzf_env_vars$'; then
        bindkey '^[e' fzf_env_vars
        ((bindings_set++))
    fi

    if (( $+functions[fzf_projects] )) && zle -l | grep -q '^fzf_projects$'; then
        bindkey '^[j' fzf_projects
        ((bindings_set++))
    fi

    if [[ $bindings_set -gt 0 ]]; then
        echo "   ✅ FZF key bindings configured ($bindings_set functions)"
        echo "     Alt+F(files) Alt+D(dirs) Alt+G(grep) Alt+B(git) Alt+H(history) Alt+K(kill) Alt+E(env) Alt+J(projects)"
    else
        echo "   ⚠️  No FZF functions available for key binding"
    fi
}

# ============================================================================
# Modular Configuration Loading (ENHANCED WITH BETTER ERROR HANDLING)
# ============================================================================

echo "🚀 Loading Zsh configuration..."

# Only proceed with advanced configuration if not in safe mode
if [[ -z "$ZSHRC_SAFE_MODE" ]]; then
    # Load Oh My Zsh configuration first
    if [[ -f ~/.config/zsh/ohmyzsh-config.zsh ]]; then
        echo "📦 Loading Oh My Zsh configuration..."
        source ~/.config/zsh/ohmyzsh-config.zsh
        protect_path || echo "⚠️  PATH issues detected after Oh My Zsh loading"
    elif [[ -f ~/ohmyzsh-config.zsh ]]; then
        echo "📦 Loading Oh My Zsh configuration..."
        source ~/ohmyzsh-config.zsh
        protect_path || echo "⚠️  PATH issues detected after Oh My Zsh loading"
    else
        echo "⚠️  Oh My Zsh config not found"
    fi

    # Load custom extensions last
    if [[ -f ~/.config/zsh/zsh-custom-extensions.zsh ]]; then
        echo "🎨 Loading custom extensions..."
        source ~/.config/zsh/zsh-custom-extensions.zsh
        protect_path || echo "⚠️  PATH issues detected after custom extensions loading"
        setup_fzf_bindings
    elif [[ -f ~/zsh-custom-extensions.zsh ]]; then
        echo "🎨 Loading custom extensions..."
        source ~/zsh-custom-extensions.zsh
        protect_path || echo "⚠️  PATH issues detected after custom extensions loading"
        setup_fzf_bindings
    else
        echo "⚠️  Custom extensions not found"
    fi

    # Final PATH integrity check
    if ! protect_path; then
        echo "🚨 CRITICAL: PATH corruption detected - running fixpath..."
        fixpath
    fi
else
    echo "⚠️  Running in SAFE MODE - advanced features disabled"
fi

# Local configuration (if exists)
[[ -f ~/.zshrc.local ]] && source ~/.zshrc.local

# ============================================================================
# Final Status and Success Message
# ============================================================================

echo "✅ Zsh configuration loaded successfully!"
echo ""
echo "🎯 Configuration Status:"
echo "  Basic commands: $(command -v sudo >/dev/null && command -v mv >/dev/null && echo '✅ Working' || echo '❌ Broken')"
echo "  Completion system: $([ -f "$ZSH_COMPDUMP" ] && echo '✅ Active' || echo '❌ Missing')"
echo "  Syntax highlighting: $([[ "$syntax_highlighting_loaded" = true ]] && echo '✅ Loaded' || echo '⚠️  Not loaded')"
echo "  Auto suggestions: $([[ "$autosuggestions_loaded" = true ]] && echo '✅ Loaded' || echo '⚠️  Not loaded')"

if [[ -n "$ZSHRC_SAFE_MODE" ]]; then
    echo "  Mode: 🛡️  SAFE MODE (limited functionality)"
    echo ""
    echo "⚠️  SAFE MODE ACTIVE - Fix these issues:"
    echo "  1. Check PATH configuration"
    echo "  2. Ensure basic commands are available"
    echo "  3. Restart shell after fixes"
else
    echo "  Mode: 🚀 FULL FUNCTIONALITY"
    echo ""
    echo "💡 Key Bindings:"
    echo "  Ctrl+P        - Toggle prompt style"
    echo "  Alt+F         - Find and edit files (if available)"
    echo "  Alt+D         - Directory navigation (if available)"
    echo "  Alt+G         - Live grep search (if available)"
    echo "  Alt+B         - Git branch checkout (if available)"
    echo "  Alt+H         - Enhanced history (if available)"
    echo "  Alt+K         - Process manager (if available)"
    echo ""
    echo "💡 Commands:"
    echo "  compstats     - Show completion statistics"
    echo "  compreset     - Rebuild completion cache"
    echo "  fixpath       - Emergency PATH recovery"
fi

echo ""
echo "Current PATH: $PATH"
echo ""

# Cleanup temporary functions to prevent namespace pollution
unfunction _init_completion_system protect_path 2>/dev/null

zstyle ':omz:plugins:alias-finder' autoload yes
zstyle ':omz:plugins:alias-finder' longer yes
zstyle ':omz:plugins:alias-finder' cheaper yes
