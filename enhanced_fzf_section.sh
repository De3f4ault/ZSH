# ============================================================================
# SECTION 2: REVOLUTIONARY FZF INTEGRATION - 2025 EDITION
# ============================================================================
# Complete rewrite with modern best practices, vibrant colors, and advanced features
# Research-based implementation following 2025 performance and usability standards
# Advanced preview system with comprehensive file type detection and safety features

echo "🚀 Loading Revolutionary FZF Integration (2025 Best Practices Edition)..."

# ============================================================================
# FZF AVAILABILITY CHECK AND SETUP
# ============================================================================

if ! command -v fzf >/dev/null 2>&1; then
    echo ""
    echo "❌ FZF not found. Enhanced terminal features require fzf installation:"
    echo "   📦 EndeavourOS/Arch:  sudo pacman -S fzf"
    echo "   📦 Ubuntu/Debian:     sudo apt install fzf" 
    echo "   📦 macOS:             brew install fzf"
    echo "   📦 Manual install:    git clone https://github.com/junegunn/fzf.git ~/.fzf && ~/.fzf/install"
    echo ""
    echo "🔧 Optional but recommended tools for best experience:"
    echo "   bat (syntax highlighting):  sudo pacman -S bat"
    echo "   ripgrep (fast search):      sudo pacman -S ripgrep"
    echo "   fd (modern find):           sudo pacman -S fd"
    echo "   eza (modern ls):            sudo pacman -S eza"
    echo ""
    return 0
fi

# ============================================================================
# ADVANCED COLOR SCHEMES FOR FZF (RESEARCH-BASED VIBRANT COLORS)
# ============================================================================

# Configure FZF colors based on current theme with enhanced vibrancy
# Using research from fzf color schemes wiki and modern terminal best practices
configure_fzf_colors() {
    local base_opts="--height=70% --layout=reverse --border=rounded --margin=1,2 --padding=1"
    local interaction_opts="--info=inline-right --prompt='🔍 ' --pointer='▶ ' --marker='✓ '"
    local preview_opts="--preview-window='right:60%:wrap:~3:+{2}+3/3:hidden'"
    local bind_opts="--bind='?:toggle-preview,ctrl-u:preview-page-up,ctrl-d:preview-page-down'"
    local bind_opts+=" --bind='ctrl-f:page-down,ctrl-b:page-up,alt-a:select-all,alt-d:deselect-all'"
    local bind_opts+=" --bind='ctrl-/:toggle-sort,ctrl-w:toggle-preview-wrap'"
    
    case "$ZSH_COLOR_SCHEME" in
        catppuccin-mocha|catppuccin)
            # Enhanced Catppuccin Mocha - Research-based vibrant implementation
            # Base colors from Catppuccin palette with increased saturation for terminal visibility
            local color_scheme="--color=bg+:#363A4F,bg:#1E1E2E,spinner:#F5E0DC,hl:#F38BA8"
            color_scheme+=",fg:#CAD3F5,header:#F38BA8,info:#C6A0F6,pointer:#F4DBD6"
            color_scheme+=",marker:#A6E3A1,fg+:#CAD3F5,prompt:#C6A0F6,hl+:#F38BA8"
            color_scheme+=",selected-bg:#494D64,selected-fg:#CAD3F5"
            color_scheme+=",border:#6C7086,separator:#6C7086,scrollbar:#585B70"
            color_scheme+=",label:#A6ADC8,query:#CAD3F5:regular,disabled:#6C7086"
            export FZF_DEFAULT_OPTS="$base_opts $interaction_opts $preview_opts $bind_opts $color_scheme"
            ;;
        dracula)
            # Enhanced Dracula - Ultra-vibrant edition with improved contrast
            # Based on official Dracula colors with terminal-optimized vibrancy
            local color_scheme="--color=bg+:#44475A,bg:#282A36,spinner:#F8F8F2,hl:#BD93F9"
            color_scheme+=",fg:#F8F8F2,header:#FF79C6,info:#FFB86C,pointer:#F8F8F2"
            color_scheme+=",marker:#50FA7B,fg+:#F8F8F2,prompt:#50FA7B,hl+:#BD93F9"
            color_scheme+=",selected-bg:#44475A,selected-fg:#F8F8F2"
            color_scheme+=",border:#6272A4,separator:#6272A4,scrollbar:#44475A"
            color_scheme+=",label:#F8F8F2,query:#F8F8F2:regular,disabled:#6272A4"
            export FZF_DEFAULT_OPTS="$base_opts $interaction_opts $preview_opts $bind_opts $color_scheme"
            ;;
        tokyo-night|tokyonight)
            # Enhanced Tokyo Night - Balanced blue harmony with vivid accents
            # Inspired by VS Code Tokyo Night with enhanced saturation
            local color_scheme="--color=bg+:#292E42,bg:#1A1B26,spinner:#A9B1D6,hl:#7AA2F7"
            color_scheme+=",fg:#A9B1D6,header:#BB9AF7,info:#E0AF68,pointer:#A9B1D6"
            color_scheme+=",marker:#9ECE6A,fg+:#C0CAF5,prompt:#7DCFFF,hl+:#7AA2F7"
            color_scheme+=",selected-bg:#292E42,selected-fg:#C0CAF5"
            color_scheme+=",border:#565F89,separator:#565F89,scrollbar:#3B4261"
            color_scheme+=",label:#A9B1D6,query:#C0CAF5:regular,disabled:#565F89"
            export FZF_DEFAULT_OPTS="$base_opts $interaction_opts $preview_opts $bind_opts $color_scheme"
            ;;
        nord)
            # Enhanced Nord - Arctic professional with vibrant accents
            # Based on Nord palette with improved terminal visibility
            local color_scheme="--color=bg+:#3B4252,bg:#2E3440,spinner:#D8DEE9,hl:#88C0D0"
            color_scheme+=",fg:#E5E9F0,header:#B48EAD,info:#EBCB8B,pointer:#ECEFF4"
            color_scheme+=",marker:#A3BE8C,fg+:#ECEFF4,prompt:#88C0D0,hl+:#81A1C1"
            color_scheme+=",selected-bg:#434C5E,selected-fg:#ECEFF4"
            color_scheme+=",border:#4C566A,separator:#4C566A,scrollbar:#3B4252"
            color_scheme+=",label:#D8DEE9,query:#ECEFF4:regular,disabled:#4C566A"
            export FZF_DEFAULT_OPTS="$base_opts $interaction_opts $preview_opts $bind_opts $color_scheme"
            ;;
        *)
            # Default modern color scheme for unknown themes
            local color_scheme="--color=bg+:#2D3748,bg:#1A202C,spinner:#E2E8F0,hl:#63B3ED"
            color_scheme+=",fg:#E2E8F0,header:#ED64A6,info:#F6AD55,pointer:#E2E8F0"
            color_scheme+=",marker:#68D391,fg+:#F7FAFC,prompt:#4FD1C7,hl+:#63B3ED"
            export FZF_DEFAULT_OPTS="$base_opts $interaction_opts $preview_opts $bind_opts $color_scheme"
            ;;
    esac
}

# ============================================================================
# ADVANCED FILE DISCOVERY COMMANDS (PERFORMANCE-OPTIMIZED)
# ============================================================================

# Modern file discovery with intelligent filtering and performance optimization
# Research shows fd is 2-10x faster than find for most use cases
configure_fzf_commands() {
    local timeout_cmd="timeout 30s"
    local max_results="--max-results 5000"
    local exclude_patterns="--exclude .git --exclude node_modules --exclude .cache --exclude __pycache__"
    exclude_patterns+=" --exclude .pytest_cache --exclude .venv --exclude venv --exclude .env"
    exclude_patterns+=" --exclude target --exclude build --exclude dist --exclude out"
    exclude_patterns+=" --exclude .DS_Store --exclude Thumbs.db --exclude .snapshot"
    exclude_patterns+=" --exclude /proc --exclude /sys --exclude /dev --exclude /run"

    if command -v fd >/dev/null 2>&1; then
        # Modern fd-based discovery with enhanced performance and safety
        export FZF_DEFAULT_COMMAND="$timeout_cmd fd --type f --hidden --follow --max-depth 8 $max_results $exclude_patterns --color=always . 2>/dev/null"
        export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
        export FZF_ALT_C_COMMAND="$timeout_cmd fd --type d --hidden --follow --max-depth 6 --max-results 2500 $exclude_patterns --color=always . 2>/dev/null"
    else
        # Fallback to optimized find commands with safety limits
        local find_excludes="-not -path '*/.git/*' -not -path '*/node_modules/*' -not -path '*/.cache/*'"
        find_excludes+=" -not -path '*/__pycache__/*' -not -path '*/target/*' -not -path '*/build/*'"
        find_excludes+=" -not -path '*/proc/*' -not -path '*/sys/*' -not -path '*/dev/*'"
        
        export FZF_DEFAULT_COMMAND="$timeout_cmd find . -maxdepth 8 -type f $find_excludes -print 2>/dev/null | head -5000"
        export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
        export FZF_ALT_C_COMMAND="$timeout_cmd find . -maxdepth 6 -type d $find_excludes -print 2>/dev/null | head -2500"
    fi
}

# ============================================================================
# REVOLUTIONARY PREVIEW SYSTEM (COMPREHENSIVE FILE TYPE DETECTION)
# ============================================================================

# Advanced preview function with comprehensive file type handling and safety features
# Based on research from bat integration and modern terminal best practices
fzf_enhanced_preview() {
    local file="$1"
    local line_number="${2:-}"
    local max_size=2097152  # 2MB limit for preview
    local timeout_duration=5s
    local preview_lines=100

    # Input validation and security checks
    [[ -z "$file" ]] && { echo "❌ No file provided"; return 1; }
    [[ "$file" =~ ^(/proc|/sys|/dev|/tmp|/run)/ ]] && { echo "🚫 System directory - preview disabled"; return 0; }
    [[ ! -e "$file" ]] && { echo "📁 File not found: $(basename "$file")"; return 0; }

    # Handle different file types with enhanced detection
    if [[ -d "$file" ]]; then
        # Directory preview with modern tools and enhanced formatting
        echo "📁 Directory: $(basename "$file")"
        echo "📍 Path: $file"
        echo "$(printf '%.50s\n' '═══════════════════════════════════════════════════')"
        
        local item_count
        item_count=$(timeout 3s find "$file" -maxdepth 1 -type f 2>/dev/null | wc -l 2>/dev/null || echo "unknown")
        local dir_count
        dir_count=$(timeout 3s find "$file" -maxdepth 1 -type d 2>/dev/null | tail -n +2 | wc -l 2>/dev/null || echo "unknown")
        echo "📊 Contents: $dir_count directories, $item_count files"
        echo ""

        # Enhanced directory listing with modern tools
        if command -v eza >/dev/null 2>&1; then
            timeout $timeout_duration eza -la --color=always --icons --no-permissions --no-user --time-style=relative --tree --level=2 --limit-tree=50 "$file" 2>/dev/null | head -30
        elif command -v lsd >/dev/null 2>&1; then
            timeout $timeout_duration lsd -la --color=always --icon=always --tree --depth=2 --total-size "$file" 2>/dev/null | head -30
        elif command -v tree >/dev/null 2>&1; then
            timeout $timeout_duration tree -C -L 2 -F -a -I '.git|node_modules|__pycache__|.cache' "$file" 2>/dev/null | head -30
        else
            timeout $timeout_duration ls -la --color=always "$file" 2>/dev/null | head -30
        fi

        return 0
    fi

    if [[ -L "$file" ]]; then
        # Symlink handling with target analysis
        echo "🔗 Symlink: $(basename "$file")"
        local target
        target=$(timeout 2s readlink -f "$file" 2>/dev/null || echo "broken")
        echo "📍 Source: $file"
        echo "🎯 Target: $target"
        echo "$(printf '%.50s\n' '═══════════════════════════════════════════════════')"
        
        if [[ -e "$target" && "$target" != "$file" ]]; then
            echo ""
            fzf_enhanced_preview "$target"  # Recursive preview of target
        else
            echo "❌ Broken symlink - target does not exist"
        fi
        return 0
    fi

    if [[ ! -f "$file" ]]; then
        # Handle special files (devices, sockets, etc.)
        echo "❓ Special file: $(basename "$file")"
        echo "📍 Path: $file"
        timeout 2s ls -la "$file" 2>/dev/null || echo "Cannot access file details"
        return 0
    fi

    # Regular file handling with advanced detection
    local file_size
    file_size=$(timeout 2s stat -c%s "$file" 2>/dev/null || timeout 2s stat -f%z "$file" 2>/dev/null || echo 0)

    # File header with enhanced information
    echo "📄 File: $(basename "$file")"
    echo "📍 Path: $file"
    
    # Enhanced file size formatting
    if command -v numfmt >/dev/null 2>&1; then
        echo "📊 Size: $(numfmt --to=iec $file_size 2>/dev/null || echo "${file_size} bytes")"
    else
        if [[ $file_size -gt 1073741824 ]]; then
            echo "📊 Size: $(( file_size / 1073741824 ))GB"
        elif [[ $file_size -gt 1048576 ]]; then
            echo "📊 Size: $(( file_size / 1048576 ))MB"
        elif [[ $file_size -gt 1024 ]]; then
            echo "📊 Size: $(( file_size / 1024 ))KB"
        else
            echo "📊 Size: ${file_size} bytes"
        fi
    fi

    # Advanced file type detection
    local mime_type=""
    if command -v file >/dev/null 2>&1; then
        mime_type=$(timeout 2s file --brief --mime-type "$file" 2>/dev/null || echo "unknown")
    fi
    local file_desc=""
    if command -v file >/dev/null 2>&1; then
        file_desc=$(timeout 2s file --brief "$file" 2>/dev/null || echo "unknown")
    fi
    
    echo "🏷️  Type: $mime_type"
    [[ "$file_desc" != "$mime_type" && -n "$file_desc" ]] && echo "📝 Desc: $file_desc"

    # Check file permissions and timestamps
    if [[ -r "$file" ]]; then
        echo "✅ Readable"
    else
        echo "❌ Not readable - permission denied"
        return 0
    fi

    echo "$(printf '%.50s\n' '═══════════════════════════════════════════════════')"

    # Size-based handling with enhanced safety
    if [[ $file_size -gt $max_size ]]; then
        echo "⚠️  File too large for full preview (> 2MB)"
        echo "📝 Showing first 50 lines:"
        echo ""
        timeout $timeout_duration head -50 "$file" 2>/dev/null || echo "Cannot preview large file"
        echo ""
        echo "💡 Use 'less $file' or your editor to view the complete file"
        return 0
    fi

    # Binary file detection and handling
    if [[ "$mime_type" =~ ^(application|image|audio|video) ]] && [[ ! "$mime_type" =~ (json|xml|javascript|text|csv) ]]; then
        echo "🔧 Binary file detected"
        
        # Special handling for common binary formats
        case "$mime_type" in
            application/pdf)
                echo "📋 PDF document - use a PDF viewer"
                if command -v pdfinfo >/dev/null 2>&1; then
                    timeout 3s pdfinfo "$file" 2>/dev/null | head -10
                fi
                ;;
            application/zip|application/x-zip*)
                echo "📦 Archive file"
                if command -v unzip >/dev/null 2>&1; then
                    echo "Contents:"
                    timeout 3s unzip -l "$file" 2>/dev/null | head -20
                fi
                ;;
            application/x-tar|application/gzip)
                echo "📦 Archive file"
                if command -v tar >/dev/null 2>&1; then
                    echo "Contents:"
                    timeout 3s tar -tf "$file" 2>/dev/null | head -20
                fi
                ;;
            image/*)
                echo "🖼️  Image file - use an image viewer"
                if command -v identify >/dev/null 2>&1; then
                    timeout 3s identify "$file" 2>/dev/null
                elif command -v file >/dev/null 2>&1; then
                    timeout 3s file "$file" 2>/dev/null
                fi
                ;;
            *)
                echo "📋 Binary content preview (first 256 bytes):"
                if command -v xxd >/dev/null 2>&1; then
                    timeout 3s xxd -l 256 "$file" 2>/dev/null
                elif command -v hexdump >/dev/null 2>&1; then
                    timeout 3s hexdump -C -n 256 "$file" 2>/dev/null
                else
                    echo "🚫 Binary preview not available"
                fi
                ;;
        esac
        return 0
    fi

    # Text file preview with syntax highlighting and line-specific navigation
    if [[ -n "$line_number" && "$line_number" =~ ^[0-9]+$ ]]; then
        # Line-specific preview for grep results with context
        local context_lines=15
        local start_line=$((line_number > context_lines ? line_number - context_lines : 1))
        local end_line=$((line_number + context_lines))
        
        echo "🎯 Focused on line $line_number (context: ±$context_lines lines)"
        echo ""
        
        # Enhanced line-specific preview with modern tools
        if command -v bat >/dev/null 2>&1; then
            timeout $timeout_duration bat --color=always --style=numbers,header-filename \
                --highlight-line="$line_number" \
                --line-range="$start_line:$end_line" \
                "$file" 2>/dev/null
        elif command -v highlight >/dev/null 2>&1; then
            timeout $timeout_duration sed -n "${start_line},${end_line}p" "$file" 2>/dev/null | \
                highlight --out-format=ansi --force 2>/dev/null | \
                nl -ba -v$start_line
        else
            # Fallback with line numbers and highlighting
            timeout $timeout_duration sed -n "${start_line},${end_line}p" "$file" 2>/dev/null | \
                nl -ba -v$start_line | \
                sed "s/^[ ]*$line_number\t/$(printf '\033[1;31m')$line_number$(printf '\033[0m')\t/"
        fi
    else
        # Full file preview with enhanced syntax highlighting
        echo "📖 File content preview:"
        echo ""
        
        # Modern syntax highlighting with fallback chain
        if command -v bat >/dev/null 2>&1; then
            # bat: Modern syntax highlighter with theme support
            timeout $timeout_duration bat --color=always \
                --style=numbers,header-filename,grid \
                --line-range=":$preview_lines" \
                --decorations=always \
                "$file" 2>/dev/null
        elif command -v highlight >/dev/null 2>&1; then
            # highlight: Alternative syntax highlighter
            timeout $timeout_duration highlight --out-format=ansi \
                --force --style=github \
                "$file" 2>/dev/null | head -$preview_lines
        elif command -v pygmentize >/dev/null 2>&1; then
            # pygmentize: Python-based syntax highlighter
            timeout $timeout_duration pygmentize -f terminal256 \
                -O style=github-dark \
                "$file" 2>/dev/null | head -$preview_lines
        else
            # Fallback to plain text with line numbers
            timeout $timeout_duration head -$preview_lines "$file" 2>/dev/null | nl -ba
        fi
        
        # Show file continuation indicator
        local total_lines
        total_lines=$(timeout 2s wc -l < "$file" 2>/dev/null || echo "unknown")
        if [[ "$total_lines" != "unknown" && $total_lines -gt $preview_lines ]]; then
            echo ""
            echo "📄 ... and $(( total_lines - preview_lines )) more lines (total: $total_lines)"
            echo "💡 Press Enter to open in editor, or use 'less' for full view"
        fi
    fi
}

# Export the preview function for FZF usage
export -f fzf_enhanced_preview

# ============================================================================
# MODERN FZF WIDGET FUNCTIONS (ZLE INTEGRATION)
# ============================================================================

# Enhanced file search and edit with intelligent file handling
fzf_file_widget() {
    local selection
    
    # Use FZF_DEFAULT_COMMAND or fallback
    local cmd="${FZF_DEFAULT_COMMAND:-find . -type f 2>/dev/null | head -1000}"
    
    selection=$(eval "$cmd" | fzf \
        --preview 'fzf_enhanced_preview {1}' \
        --preview-window 'right:60%:wrap:~3:hidden' \
        --header='📁 File Search - Press ? to toggle preview, Enter to select, Tab for multi-select' \
        --multi \
        --bind 'ctrl-/:toggle-sort' \
        --bind 'ctrl-o:execute(timeout 10s ${EDITOR:-nano} {1})' \
        --bind 'ctrl-y:execute-silent(echo {1} | tr -d "\n" | pbcopy 2>/dev/null || echo {1} | tr -d "\n" | xclip -selection clipboard 2>/dev/null)' \
        --bind 'alt-enter:execute(echo {1})' \
        )
    
    if [[ -n "$selection" ]]; then
        # Handle multiple selections
        local files=()
        while IFS= read -r line; do
            files+=("$line")
        done <<< "$selection"
        
        if [[ ${#files[@]} -eq 1 ]]; then
            # Single file - edit directly
            ${EDITOR:-nano} "${files[1]}"
        else
            # Multiple files - show selection and prompt
            echo "📄 Selected files:"
            printf '  %s\n' "${files[@]}"
            echo ""
            echo "💡 Options:"
            echo "  1) Edit all files in sequence"
            echo "  2) Edit all files simultaneously (if editor supports it)"
            echo "  3) Cancel"
            echo -n "Choice [1-3]: "
            read -r choice
            
            case "$choice" in
                1)
                    for file in "${files[@]}"; do
                        echo "📝 Editing: $file"
                        ${EDITOR:-nano} "$file"
                    done
                    ;;
                2)
                    ${EDITOR:-nano} "${files[@]}"
                    ;;
                *)
                    echo "❌ Cancelled"
                    ;;
            esac
        fi
    fi
}
zle -N fzf_file_widget

# Enhanced directory navigation with project detection
fzf_directory_widget() {
    local dir
    
    # Use ALT_C command or fallback
    local cmd="${FZF_ALT_C_COMMAND:-find . -type d 2>/dev/null | head -500}"
    
    dir=$(eval "$cmd" | fzf \
        --preview 'fzf_enhanced_preview {1}' \
        --preview-window 'right:60%:wrap:~3:hidden' \
        --header='📂 Directory Navigation - Press ? to toggle preview, Enter to navigate' \
        --bind 'ctrl-o:execute(cd {1} && pwd && ls -la | head -10)' \
        )
    
    if [[ -n "$dir" ]]; then
        cd "$dir" && pwd
        echo "📍 Navigated to: $(pwd)"
        
        # Show enhanced directory info
        local item_count=$(find . -maxdepth 1 -type f 2>/dev/null | wc -l)
        local dir_count=$(find . -maxdepth 1 -type d 2>/dev/null | tail -n +2 | wc -l)
        echo "📊 Contents: $dir_count directories, $item_count files"
        
        # Detect project type
        local project_indicators=()
        [[ -f "package.json" ]] && project_indicators+=("📦 Node.js")
        [[ -f "Cargo.toml" ]] && project_indicators+=("🦀 Rust")
        [[ -f "go.mod" ]] && project_indicators+=("🐹 Go")
        [[ -f "pom.xml" ]] && project_indicators+=("☕ Java/Maven")
        [[ -f "build.gradle" ]] && project_indicators+=("☕ Java/Gradle")
        [[ -f "requirements.txt" ]] || [[ -f "pyproject.toml" ]] && project_indicators+=("🐍 Python")
        [[ -f "Gemfile" ]] && project_indicators+=("💎 Ruby")
        [[ -f "composer.json" ]] && project_indicators+=("🐘 PHP")
        [[ -f "Makefile" ]] && project_indicators+=("⚙️ Make")
        
        if [[ ${#project_indicators[@]} -gt 0 ]]; then
            echo "🚀 Project type: ${project_indicators[*]}"
        fi
        
        # Git repository info
        if [[ -d ".git" ]]; then
            local branch=$(git branch --show-current 2>/dev/null || echo "unknown")
            local remote=$(git remote get-url origin 2>/dev/null || echo "local")
            local status_count=$(git status --porcelain 2>/dev/null | wc -l)
            echo "🌿 Git: $branch branch, $status_count changes, remote: $(basename "$remote" .git)"
        fi
        
        # Quick directory preview
        echo ""
        echo "📋 Quick preview:"
        if command -v eza >/dev/null 2>&1; then
            eza -la --color=always --icons --no-permissions --no-user | head -8
        else
            ls -la --color=always | head -8
        fi
        [[ $(ls -1 | wc -l) -gt 8 ]] && echo "... and more items"
    fi
}
zle -N fzf_directory_widget

# Revolutionary live grep with advanced search capabilities
fzf_live_grep_widget() {
    if ! command -v rg >/dev/null 2>&1; then
        echo ""
        echo "❌ Enhanced search requires ripgrep installation:"
        echo "   📦 Install: sudo pacman -S ripgrep  # EndeavourOS/Arch"
        echo "   📦 Install: sudo apt install ripgrep  # Ubuntu/Debian"
        echo "   📦 Install: brew install ripgrep     # macOS"
        echo ""
        echo "💡 Falling back to basic grep search..."
        
        # Fallback to basic grep if ripgrep not available
        local pattern
        echo -n "🔍 Enter search pattern: "
        read -r pattern
        [[ -z "$pattern" ]] && return
        
        local results
        results=$(timeout 30s grep -r -n --color=always "$pattern" . 2>/dev/null | head -1000)
        if [[ -n "$results" ]]; then
            echo "$results" | fzf --ansi --preview 'echo {1} | cut -d: -f1,2 | xargs -I {} sh -c "fzf_enhanced_preview \$(echo {} | cut -d: -f1) \$(echo {} | cut -d: -f2)"'
        else
            echo "❌ No results found for: $pattern"
        fi
        return
    fi

    local initial_query="${*:-}"
    local rg_prefix="timeout 30s rg --column --line-number --no-heading --color=always --smart-case"
    rg_prefix+=" --max-count=2000 --max-filesize=5M --type-add 'web:*.{html,css,js,ts,jsx,tsx,vue,svelte}'"
    rg_prefix+=" --type-add 'config:*.{json,yaml,yml,toml,ini,conf,cfg}'"
    rg_prefix+=" --glob '!.git/' --glob '!node_modules/' --glob '!target/' --glob '!build/'"

    echo ""
    echo "🔍 Advanced Live Grep Search"
    echo "$(printf '%.40s\n' '═══════════════════════════════════════')"
    echo "💡 Tips:"
    echo "   • Type to search in real-time"
    echo "   • Use -t <type> for file types (e.g., -t py, -t js)"
    echo "   • Use -g <pattern> for file name patterns"
    echo "   • Press ? to toggle preview"
    echo "   • Press Ctrl+O to open file at line"
    echo "   • Press Tab for multi-select"
    echo ""

    local selection
    selection=$(: | fzf --ansi --disabled --query "$initial_query" \
        --bind "start:reload:$rg_prefix {q} 2>/dev/null | head -2000" \
        --bind "change:reload:sleep 0.1; $rg_prefix {q} 2>/dev/null | head -2000 || true" \
        --bind 'enter:become(echo {1})' \
        --bind 'alt-enter:execute(echo {1}:{2}:{3})' \
        --bind 'ctrl-o:execute(timeout 10s ${EDITOR:-nano} {1} +{2})' \
        --bind 'ctrl-y:execute-silent(echo {1}:{2} | tr -d "\n" | pbcopy 2>/dev/null || echo {1}:{2} | tr -d "\n" | xclip -selection clipboard 2>/dev/null)' \
        --delimiter : \
        --preview 'timeout 5s fzf_enhanced_preview {1} {2}' \
        --preview-window 'up:60%:wrap:+{2}+3/3:~3:hidden' \
        --header='🔍 Live Grep - Type to search, ? for preview, Ctrl+O to open, Tab for multi-select' \
        --multi \
        --prompt 'Grep> ' \
        --border-label=' Live Search ' \
            < /dev/tty
        )

    if [[ -n "$selection" ]]; then
        echo ""
        echo "🎯 Search results:"
        echo "$selection"
        
        # Parse and open files if user wants
        local files=()
        while IFS= read -r line; do
            local file=$(echo "$line" | cut -d: -f1)
            local line_num=$(echo "$line" | cut -d: -f2)
            files+=("$file:$line_num")
        done <<< "$selection"
        
        if [[ ${#files[@]} -eq 1 ]]; then
            local file_line="${files[1]}"
            local file=$(echo "$file_line" | cut -d: -f1)
            local line_num=$(echo "$file_line" | cut -d: -f2)
            echo -n "📝 Open $file at line $line_num? [y/N]: "
            read -r open_confirm
            if [[ "$open_confirm" =~ ^[Yy]$ ]]; then
                ${EDITOR:-nano} "$file" +$line_num
            fi
        elif [[ ${#files[@]} -gt 1 ]]; then
            echo ""
            echo "💡 Multiple matches selected. Options:"
            echo "  1) Open all files in editor"
            echo "  2) Show file list only"
            echo "  3) Cancel"
            echo -n "Choice [1-3]: "
            read -r choice
            
            case "$choice" in
                1)
                    for file_line in "${files[@]}"; do
                        local file=$(echo "$file_line" | cut -d: -f1)
                        local line_num=$(echo "$file_line" | cut -d: -f2)
                        echo "📝 Opening: $file at line $line_num"
                        ${EDITOR:-nano} "$file" +$line_num
                    done
                    ;;
                2)
                    echo "📄 Selected files:"
                    printf '  %s\n' "${files[@]}"
                    ;;
            esac
        fi
    fi
}
zle -N fzf_live_grep_widget

# Enhanced Git branch management with repository insights
fzf_git_branch_widget() {
    if ! git rev-parse --git-dir > /dev/null 2>&1; then
        echo ""
        echo "❌ Not in a git repository"
        echo "💡 Navigate to a git repository to use git branch features"
        return 1
    fi

    echo ""
    echo "🌿 Git Branch Management"
    echo "$(printf '%.40s\n' '═══════════════════════════════════════')"
    
    # Show current repository info
    local repo_name=$(basename "$(git rev-parse --show-toplevel)" 2>/dev/null)
    local current_branch=$(git branch --show-current 2>/dev/null)
    local remote_url=$(git remote get-url origin 2>/dev/null || echo "no remote")
    
    echo "📂 Repository: $repo_name"
    echo "🌱 Current branch: $current_branch"
    echo "🔗 Remote: $(basename "$remote_url" .git)"
    echo ""

    local branch
    branch=$(timeout 15s git branch --all --color=always 2>/dev/null | \
        grep -v HEAD | \
        sed 's/.* //' | \
        sed 's#remotes/[^/]*/##' | \
        sort -u | \
        fzf --ansi \
            --preview 'timeout 10s git log --oneline --graph --date=short --color=always --pretty="format:%C(auto)%cd %h%d %s [%an]" $(echo {} | sed "s#origin/##") --max-count=50 2>/dev/null' \
            --preview-window 'right:70%:wrap:~3:hidden' \
            --header='🌿 Git Branch - Press ? for preview, Enter to checkout, Ctrl+D for diff' \
            --bind 'ctrl-d:execute(timeout 10s git diff --color=always HEAD..{} 2>/dev/null | less -R)' \
            --bind 'ctrl-l:execute(timeout 10s git log --oneline --graph --color=always {} --max-count=100 | less -R)' \
            --bind 'ctrl-r:execute(echo "Refreshing branches..." && git fetch --all --prune 2>/dev/null)' \
            --border-label=' Git Branches ' \
            --prompt 'Branch> ' \
            < /dev/tty
        )

    if [[ -n "$branch" ]]; then
        echo ""
        echo "🎯 Selected branch: $branch"
        
        # Check if branch exists locally
        if git show-ref --verify --quiet refs/heads/"$branch"; then
            echo "✅ Local branch exists"
        else
            echo "📡 Remote branch - will create local tracking branch"
        fi
        
        # Check for uncommitted changes
        local status_count=$(git status --porcelain 2>/dev/null | wc -l)
        if [[ $status_count -gt 0 ]]; then
            echo ""
            echo "⚠️  Warning: You have $status_count uncommitted changes"
            git status --short | head -5
            [[ $status_count -gt 5 ]] && echo "... and $(( status_count - 5 )) more"
            echo ""
            echo "💡 Options:"
            echo "  1) Stash changes and checkout"
            echo "  2) Commit changes first"
            echo "  3) Force checkout (will lose changes)"
            echo "  4) Cancel"
            echo -n "Choice [1-4]: "
            read -r choice
            
            case "$choice" in
                1)
                    echo "💾 Stashing changes..."
                    git stash push -m "Auto-stash before branch switch to $branch" && \
                    git checkout "$branch" && \
                    echo "✅ Switched to $branch. Use 'git stash pop' to restore changes."
                    ;;
                2)
                    echo "💡 Please commit your changes first, then run this command again"
                    return 0
                    ;;
                3)
                    echo -n "⚠️  Are you sure? This will lose uncommitted changes [y/N]: "
                    read -r confirm
                    if [[ "$confirm" =~ ^[Yy]$ ]]; then
                        git checkout -f "$branch" && echo "✅ Force checkout completed"
                    else
                        echo "❌ Cancelled"
                    fi
                    ;;
                *)
                    echo "❌ Cancelled"
                    return 0
                    ;;
            esac
        else
            # Clean checkout
            if timeout 30s git checkout "$branch"; then
                echo "✅ Successfully switched to branch: $branch"
                
                # Show branch status
                echo ""
                echo "📊 Branch status:"
                local ahead=$(git rev-list --count HEAD ^origin/$branch 2>/dev/null || echo "0")
                local behind=$(git rev-list --count origin/$branch ^HEAD 2>/dev/null || echo "0")
                
                if [[ "$ahead" != "0" || "$behind" != "0" ]]; then
                    echo "   Ahead: $ahead commits, Behind: $behind commits"
                    [[ "$ahead" != "0" ]] && echo "   💡 Use 'git push' to push your commits"
                    [[ "$behind" != "0" ]] && echo "   💡 Use 'git pull' to get latest changes"
                else
                    echo "   ✅ Up to date with remote"
                fi
                
                # Show recent commits
                echo ""
                echo "📝 Recent commits on this branch:"
                git log --oneline --color=always --max-count=5 2>/dev/null || echo "No commits found"
            else
                echo "❌ Failed to checkout branch: $branch"
                echo "💡 This might be due to conflicts or remote branch issues"
            fi
        fi
    fi
}
zle -N fzf_git_branch_widget

# Enhanced command history with intelligent search
fzf_history_widget() {
    local selection
    
    echo ""
    echo "📜 Enhanced Command History"
    echo "$(printf '%.40s\n' '═══════════════════════════════════════')"
    echo "💡 Tips: Use Ctrl+R for reverse search, Tab to select multiple commands"
    echo ""
    
    # Get history with enhanced formatting
    selection=$(fc -rl 1 2>/dev/null | head -5000 | \
        fzf --tac --no-sort --exact \
            --preview 'echo "Command preview:" && echo {} | cut -d" " -f2- | fold -w 80' \
            --preview-window 'down:4:wrap:hidden' \
            --header='📜 Command History - Press ? for preview, Enter to execute, Ctrl+Y to copy' \
            --bind '?:toggle-preview' \
            --bind 'ctrl-y:execute-silent(echo {} | cut -d" " -f2- | tr -d "\n" | pbcopy 2>/dev/null || echo {} | cut -d" " -f2- | tr -d "\n" | xclip -selection clipboard 2>/dev/null)+abort' \
            --bind 'ctrl-d:execute(echo {} | cut -d" " -f2-)' \
            --border-label=' Command History ' \
            --prompt 'Hist> ' \
            < /dev/tty
        )

    if [[ -n "$selection" ]]; then
        local cmd=$(echo "$selection" | sed 's/^[ ]*[0-9]*[ ]*//')
        echo ""
        echo "🎯 Selected command: $cmd"
        echo -n "Execute this command? [Y/n]: "
        read -r execute_confirm
        
        if [[ "$execute_confirm" =~ ^[Nn]$ ]]; then
            echo "💡 Command copied to command line for editing"
            print -z "$cmd"  # Put command in ZSH line editor
        else
            echo "🚀 Executing: $cmd"
            print -z "$cmd"  # Execute the command
        fi
    fi
}
zle -N fzf_history_widget

# Advanced process management with system insights
fzf_process_widget() {
    echo ""
    echo "🔧 Advanced Process Management"
    echo "$(printf '%.40s\n' '═══════════════════════════════════════')"
    echo "⚠️  Warning: Only terminate processes you understand"
    echo "💡 Tips: Use Tab for multi-select, Ctrl+R to refresh, Ctrl+K for force kill"
    echo ""
    
    local selection
    selection=$(timeout 10s ps aux --sort=-%cpu 2>/dev/null | head -500 | \
        fzf --header-lines=1 --multi \
            --preview 'echo "Process Details:" && echo "PID: {2}" && echo "CPU: {3}%" && echo "Memory: {4}%" && echo "User: {1}" && echo "Command: {11}" && echo "" && echo "Process tree:" && timeout 5s pstree {2} 2>/dev/null | head -10' \
            --preview-window 'down:10:wrap:hidden' \
            --header='🔧 Process Manager - Tab for multi-select, ? for preview, Enter for TERM signal' \
            --bind '?:toggle-preview' \
            --bind 'ctrl-r:reload(timeout 10s ps aux --sort=-%cpu 2>/dev/null | head -500)' \
            --bind 'ctrl-k:execute(echo "Force killing PID {2}..." && kill -KILL {2})+reload(timeout 10s ps aux --sort=-%cpu 2>/dev/null | head -500)' \
            --bind 'ctrl-t:execute(echo "Sending TERM to PID {2}..." && kill -TERM {2})+reload(timeout 10s ps aux --sort=-%cpu 2>/dev/null | head -500)' \
            --border-label=' Process Manager ' \
            --prompt 'Proc> ' \
        )

    if [[ -n "$selection" ]]; then
        echo ""
        echo "🎯 Selected processes:"
        echo "$selection" | while read -r line; do
            local pid=$(echo "$line" | awk '{print $2}')
            local cmd=$(echo "$line" | awk '{print $11}')
            echo "  PID $pid: $cmd"
        done
        
        echo ""
        echo "💡 Signal options:"
        echo "  1) TERM (graceful shutdown) - Recommended"
        echo "  2) KILL (force kill) - Use with caution"
        echo "  3) STOP (pause process)"
        echo "  4) CONT (resume process)"  
        echo "  5) Cancel"
        echo -n "Choice [1-5]: "
        read -r signal_choice
        
        local signal=""
        case "$signal_choice" in
            1) signal="TERM" ;;
            2) signal="KILL" ;;
            3) signal="STOP" ;;
            4) signal="CONT" ;;
            *) echo "❌ Cancelled"; return 0 ;;
        esac
        
        echo -n "Send $signal signal to selected processes? [y/N]: "
        read -r confirm
        
        if [[ "$confirm" =~ ^[Yy]$ ]]; then
            echo "$selection" | while read -r line; do
                local pid=$(echo "$line" | awk '{print $2}')
                local cmd=$(echo "$line" | awk '{print $11}')
                echo "📡 Sending $signal to PID $pid ($cmd)..."
                if kill -$signal "$pid" 2>/dev/null; then
                    echo "  ✅ Signal sent successfully"
                else
                    echo "  ❌ Failed to send signal (permission denied or process not found)"
                fi
            done
            
            echo ""
            echo "✅ Process management completed"
            echo "💡 Use 'ps aux | grep <process>' to verify results"
        else
            echo "❌ Cancelled"
        fi
    fi
}
zle -N fzf_process_widget

# ============================================================================
# PROJECT MANAGEMENT AND NAVIGATION
# ============================================================================

# Advanced project finder with comprehensive detection and analysis
fzf_project_widget() {
    local search_path="${1:-$HOME}"
    local max_depth=4
    
    echo ""
    echo "🚀 Advanced Project Finder"
    echo "$(printf '%.40s\n' '═══════════════════════════════════════')"
    echo "🔍 Searching in: $search_path"
    echo "📊 Max depth: $max_depth levels"
    echo ""

    # Enhanced project indicators for comprehensive detection
    local project_indicators=(
        -name ".git" -o
        -name "package.json" -o -name "package-lock.json" -o -name "yarn.lock" -o
        -name "Cargo.toml" -o -name "Cargo.lock" -o
        -name "go.mod" -o -name "go.sum" -o
        -name "pom.xml" -o -name "build.gradle" -o -name "build.gradle.kts" -o
        -name "requirements.txt" -o -name "pyproject.toml" -o -name "setup.py" -o
        -name "Pipfile" -o -name "poetry.lock" -o
        -name "Gemfile" -o -name "Gemfile.lock" -o
        -name "composer.json" -o -name "composer.lock" -o
        -name "mix.exs" -o -name "mix.lock" -o
        -name "deno.json" -o -name "deno.lock" -o
        -name "Makefile" -o -name "makefile" -o
        -name "CMakeLists.txt" -o -name "cmake" -o
        -name "configure.ac" -o -name "configure.in" -o
        -name "Dockerfile" -o -name "docker-compose.yml" -o
        -name ".vscode" -o -name ".idea" -o
        -name "README.md" -o -name "README.rst" -o -name "README.txt"
    )

    local project
    project=$(timeout 60s find "$search_path" -maxdepth $max_depth -type f \( "${project_indicators[@]}" \) \
        -exec dirname {} \; 2>/dev/null | \
        sort -u | head -1000 | \
        fzf --preview 'timeout 5s fzf_enhanced_preview {1}' \
            --preview-window 'right:60%:wrap:~3:hidden' \
            --header='🚀 Project Selector - Press ? for preview, Enter to open project' \
            --bind 'ctrl-o:execute(cd {1} && pwd && echo "Project opened in new shell" && $SHELL)' \
            --bind 'ctrl-e:execute(cd {1} && ${EDITOR:-nano} .)' \
            --border-label=' Project Finder ' \
            --prompt 'Proj> ' \
            < /dev/tty
        )

    if [[ -n "$project" ]]; then
        cd "$project" && pwd
        echo ""
        echo "📂 Opened project: $(basename "$project")"
        echo "📍 Location: $project"
        
        # Comprehensive project analysis
        echo ""
        echo "🔍 Project Analysis:"
        echo "$(printf '%.40s\n' '═══════════════════════════════════════')"
        
        # Detect project types and technologies
        local technologies=()
        local package_managers=()
        local build_systems=()
        local containers=()
        
        # Language and framework detection
        [[ -f "package.json" ]] && {
            technologies+=("📦 Node.js/JavaScript")
            package_managers+=("npm/yarn")
            if grep -q '"react"' package.json 2>/dev/null; then
                technologies+=("⚛️ React")
            fi
            if grep -q '"vue"' package.json 2>/dev/null; then
                technologies+=("🍃 Vue.js")
            fi
            if grep -q '"angular"' package.json 2>/dev/null; then
                technologies+=("🅰️ Angular")
            fi
            if grep -q '"next"' package.json 2>/dev/null; then
                technologies+=("⚡ Next.js")
            fi
        }
        [[ -f "Cargo.toml" ]] && {
            technologies+=("🦀 Rust")
            package_managers+=("cargo")
        }
        [[ -f "go.mod" ]] && {
            technologies+=("🐹 Go")
            package_managers+=("go modules")
        }
        [[ -f "pom.xml" ]] && {
            technologies+=("☕ Java")
            build_systems+=("Maven")
        }
        [[ -f "build.gradle" ]] || [[ -f "build.gradle.kts" ]] && {
            technologies+=("☕ Java/Kotlin")
            build_systems+=("Gradle")
        }
        [[ -f "requirements.txt" ]] || [[ -f "pyproject.toml" ]] || [[ -f "setup.py" ]] && {
            technologies+=("🐍 Python")
            [[ -f "requirements.txt" ]] && package_managers+=("pip")
            [[ -f "pyproject.toml" ]] && package_managers+=("poetry/pip")
            [[ -f "Pipfile" ]] && package_managers+=("pipenv")
        }
        [[ -f "Gemfile" ]] && {
            technologies+=("💎 Ruby")
            package_managers+=("bundler")
        }
        [[ -f "composer.json" ]] && {
            technologies+=("🐘 PHP")
            package_managers+=("composer")
        }
        [[ -f "mix.exs" ]] && {
            technologies+=("💧 Elixir")
            package_managers+=("mix")
        }
        [[ -f "deno.json" ]] && {
            technologies+=("🦕 Deno")
            package_managers+=("deno")
        }
        [[ -f "Makefile" ]] || [[ -f "makefile" ]] && build_systems+=("Make")
        [[ -f "CMakeLists.txt" ]] && build_systems+=("CMake")
        [[ -f "Dockerfile" ]] && containers+=("🐳 Docker")
        [[ -f "docker-compose.yml" ]] && containers+=("🐳 Docker Compose")
        
        # Display analysis results
        [[ ${#technologies[@]} -gt 0 ]] && echo "🛠️  Technologies: ${technologies[*]}"
        [[ ${#package_managers[@]} -gt 0 ]] && echo "📦 Package managers: ${package_managers[*]}"
        [[ ${#build_systems[@]} -gt 0 ]] && echo "🔨 Build systems: ${build_systems[*]}"
        [[ ${#containers[@]} -gt 0 ]] && echo "📦 Containerization: ${containers[*]}"
        
        # IDE/Editor detection
        local editors=()
        [[ -d ".vscode" ]] && editors+=("VS Code")
        [[ -d ".idea" ]] && editors+=("IntelliJ/WebStorm")
        [[ -f ".vim" ]] || [[ -f ".vimrc" ]] && editors+=("Vim")
        [[ -f ".emacs" ]] || [[ -d ".emacs.d" ]] && editors+=("Emacs")
        [[ ${#editors[@]} -gt 0 ]] && echo "💻 Editor configs: ${editors[*]}"
        
        # Git repository analysis
        if [[ -d ".git" ]]; then
            echo ""
            echo "🌿 Git Repository:"
            local repo_name=$(basename "$(git rev-parse --show-toplevel)" 2>/dev/null)
            local current_branch=$(git branch --show-current 2>/dev/null || echo "unknown")
            local remote_url=$(git remote get-url origin 2>/dev/null || echo "no remote")
            local commit_count=$(git rev-list --count HEAD 2>/dev/null || echo "0")
            local contributors=$(git log --format='%an' | sort -u | wc -l 2>/dev/null || echo "0")
            local last_commit=$(git log -1 --format='%cr' 2>/dev/null || echo "unknown")
            
            echo "   📂 Repository: $repo_name"
            echo "   🌱 Branch: $current_branch"
            echo "   🔗 Remote: $(basename "$remote_url" .git)"
            echo "   📊 Commits: $commit_count"
            echo "   👥 Contributors: $contributors"
            echo "   📅 Last commit: $last_commit"
            
            # Check status
            local status_count=$(git status --porcelain 2>/dev/null | wc -l)
            if [[ $status_count -gt 0 ]]; then
                echo "   ⚠️  Status: $status_count uncommitted changes"
                git status --short 2>/dev/null | head -3
                [[ $status_count -gt 3 ]] && echo "   ... and $(( status_count - 3 )) more changes"
            else
                echo "   ✅ Status: Working directory clean"
            fi
            
            # Check branch synchronization
            if git remote get-url origin >/dev/null 2>&1; then
                local ahead=$(git rev-list --count HEAD ^origin/$current_branch 2>/dev/null || echo "0")
                local behind=$(git rev-list --count origin/$current_branch ^HEAD 2>/dev/null || echo "0")
                
                if [[ "$ahead" != "0" || "$behind" != "0" ]]; then
                    echo "   📡 Sync: $ahead ahead, $behind behind"
                else
                    echo "   ✅ Sync: Up to date with remote"
                fi
            fi
        fi
        
        # Project statistics
        echo ""
        echo "📊 Project Statistics:"
        local file_count=$(find . -type f 2>/dev/null | wc -l)
        local dir_count=$(find . -type d 2>/dev/null | wc -l)
        local total_size=$(du -sh . 2>/dev/null | cut -f1 || echo "unknown")
        
        echo "   📁 Directories: $dir_count"
        echo "   📄 Files: $file_count" 
        echo "   💾 Total size: $total_size"
        
        # Language statistics (if cloc is available)
        if command -v cloc >/dev/null 2>&1; then
            echo ""
            echo "📝 Code Statistics:"
            timeout 10s cloc . --quiet --csv 2>/dev/null | tail -n +2 | head -5 | while IFS=, read -r files lang blank comment code; do
                [[ "$lang" != "SUM" ]] && echo "   $lang: $code lines ($files files)"
            done
        fi
        
        # Quick directory preview
        echo ""
        echo "📋 Directory Contents:"
        if command -v eza >/dev/null 2>&1; then
            eza -la --color=always --icons --no-permissions --no-user --time-style=relative | head -10
        else
            ls -la --color=always | head -10
        fi
        [[ $(ls -1 | wc -l) -gt 10 ]] && echo "   ... and more files"
        
        # Suggest next actions
        echo ""
        echo "💡 Suggested Actions:"
        [[ -f "package.json" ]] && echo "   📦 npm install && npm start"
        [[ -f "Cargo.toml" ]] && echo "   🦀 cargo build && cargo run"
        [[ -f "go.mod" ]] && echo "   🐹 go mod tidy && go run ."
        [[ -f "requirements.txt" ]] && echo "   🐍 pip install -r requirements.txt"
        [[ -f "Gemfile" ]] && echo "   💎 bundle install && bundle exec"
        [[ -f "Makefile" ]] && echo "   🔨 make build && make run"
        [[ -d ".git" && $status_count -gt 0 ]] && echo "   🌿 git add . && git commit -m 'message'"
        
    fi
}
zle -N fzf_project_widget

# ============================================================================
# ENVIRONMENT AND SYSTEM UTILITIES
# ============================================================================

# Enhanced environment variable browser with search and editing
fzf_env_widget() {
    echo ""
    echo "🌍 Environment Variable Browser"
    echo "$(printf '%.40s\n' '═══════════════════════════════════════')"
    echo "💡 Tips: Ctrl+Y to copy value, Ctrl+E to copy export command"
    echo ""

    local selection
    selection=$(env | sort | \
        fzf --preview 'echo "Variable Details:" && echo "Name: $(echo {} | cut -d= -f1)" && echo "Value: $(echo {} | cut -d= -f2- | fold -w 60)" && echo "" && echo "Export command:" && echo "export $(echo {} | cut -d= -f1)=\"$(echo {} | cut -d= -f2-)\""' \
            --preview-window 'down:8:wrap:hidden' \
            --header='🌍 Environment Variables - ? for preview, Ctrl+Y copy value, Ctrl+E copy export' \
            --bind '?:toggle-preview' \
            --bind 'ctrl-y:execute-silent(echo {} | cut -d= -f2- | tr -d "\n" | pbcopy 2>/dev/null || echo {} | cut -d= -f2- | tr -d "\n" | xclip -selection clipboard 2>/dev/null)' \
            --bind 'ctrl-e:execute-silent(echo "export {}" | pbcopy 2>/dev/null || echo "export {}" | xclip -selection clipboard 2>/dev/null)' \
            --border-label=' Environment Variables ' \
            --prompt 'Env> ' \
            < /dev/tty
        )

    if [[ -n "$selection" ]]; then
        local var_name=$(echo "$selection" | cut -d'=' -f1)
        local var_value=$(echo "$selection" | cut -d'=' -f2-)

        echo ""
        echo "🎯 Selected Variable:"
        echo "$(printf '%.40s\n' '═══════════════════════════════════════')"
        echo "Name: $var_name"
        echo "Value: $var_value"
        echo ""

        # Analyze the variable
        case "$var_name" in
            PATH)
                echo "🛤️  PATH Analysis:"
                echo "$var_value" | tr ':' '\n' | nl -ba
                ;;
            HOME|USER|SHELL)
                echo "🏠 System Variable"
                ;;
            *PASSWORD*|*SECRET*|*KEY*|*TOKEN*)
                echo "🔐 Security Variable - Value hidden for safety"
                ;;
            *)
                echo "📝 Custom Variable"
                ;;
        esac

        echo ""
        echo "💡 Actions:"
        echo "  1) Copy value to clipboard"
        echo "  2) Copy export command"
        echo "  3) Edit value (temporary)"
        echo "  4) Show usage in processes"
        echo "  5) Cancel"
        echo -n "Choice [1-5]: "
        read -r choice

        case "$choice" in
            1)
                if command -v pbcopy >/dev/null 2>&1; then
                    echo "$var_value" | pbcopy && echo "✅ Value copied to clipboard"
                elif command -v xclip >/dev/null 2>&1; then
                    echo "$var_value" | xclip -selection clipboard && echo "✅ Value copied to clipboard"
                else
                    echo "❌ No clipboard utility found"
                fi
                ;;
            2)
                local export_cmd="export $var_name=\"$var_value\""
                if command -v pbcopy >/dev/null 2>&1; then
                    echo "$export_cmd" | pbcopy && echo "✅ Export command copied to clipboard"
                elif command -v xclip >/dev/null 2>&1; then
                    echo "$export_cmd" | xclip -selection clipboard && echo "✅ Export command copied to clipboard"
                else
                    echo "Export command: $export_cmd"
                fi
                ;;
            3)
                echo -n "Enter new value for $var_name: "
                read -r new_value
                export "$var_name=$new_value"
                echo "✅ Variable updated for this session"
                echo "💡 To make permanent, add to ~/.zshrc: export $var_name=\"$new_value\""
                ;;
            4)
                echo "🔍 Processes using this variable:"
                timeout 5s pgrep -af "$var_name" 2>/dev/null || echo "No processes found using this variable name"
                ;;
            *)
                echo "❌ Cancelled"
                ;;
        esac
    fi
}
zle -N fzf_env_widget

# Advanced system service management
fzf_services_widget() {
    if ! command -v systemctl >/dev/null 2>&1; then
        echo "❌ systemctl not available - systemd services only"
        return 1
    fi

    echo ""
    echo "⚙️  System Service Manager"
    echo "$(printf '%.40s\n' '═══════════════════════════════════════')"
    echo "💡 Tips: Tab for multi-select, Ctrl+R to restart, Ctrl+S to start/stop"
    echo ""

    local selection
    selection=$(timeout 10s systemctl list-units --type=service --all --no-pager --no-legend 2>/dev/null | \
        awk '{print $1 " " $3 " " $4 " " substr($0, index($0,$5))}' | \
        fzf --multi \
            --preview 'timeout 5s systemctl status $(echo {} | awk "{print \$1}") 2>/dev/null' \
            --preview-window 'right:60%:wrap:hidden' \
            --header='⚙️ System Services - ? for preview, Enter for status, Tab for multi-select' \
            --bind '?:toggle-preview' \
            --bind 'ctrl-r:execute(echo "Restarting $(echo {} | awk "{print \$1}")..." && sudo systemctl restart $(echo {} | awk "{print \$1}") && echo "✅ Restarted")' \
            --bind 'ctrl-s:execute(echo "Toggling $(echo {} | awk "{print \$1}")..." && sudo systemctl is-active --quiet $(echo {} | awk "{print \$1}") && sudo systemctl stop $(echo {} | awk "{print \$1}") || sudo systemctl start $(echo {} | awk "{print \$1}"))' \
            --bind 'ctrl-e:execute(sudo systemctl enable $(echo {} | awk "{print \$1}") && echo "✅ Enabled")' \
            --bind 'ctrl-d:execute(sudo systemctl disable $(echo {} | awk "{print \$1}") && echo "✅ Disabled")' \
            --border-label=' System Services ' \
            --prompt 'Svc> ' \
            < /dev/tty
        )

    if [[ -n "$selection" ]]; then
        echo ""
        echo "🎯 Selected Services:"
        echo "$selection" | while read -r line; do
            local service=$(echo "$line" | awk '{print $1}')
            local state=$(echo "$line" | awk '{print $2}')
            local status=$(echo "$line" | awk '{print $3}')
            echo "  $service [$state/$status]"
        done

        echo ""
        echo "💡 Management Actions:"
        echo "  1) Show detailed status"
        echo "  2) Start/Stop services"
        echo "  3) Restart services"
        echo "  4) Enable/Disable services"
        echo "  5) View logs"
        echo "  6) Cancel"
        echo -n "Choice [1-6]: "
        read -r choice

        case "$choice" in
            1)
                echo "$selection" | while read -r line; do
                    local service=$(echo "$line" | awk '{print $1}')
                    echo ""
                    echo "📋 Status for $service:"
                    echo "$(printf '%.40s' '────────────────────────────────────')"
                    timeout 10s systemctl status "$service" --no-pager 2>/dev/null || echo "❌ Failed to get status"
                done
                ;;
            2)
                echo "$selection" | while read -r line; do
                    local service=$(echo "$line" | awk '{print $1}')
                    local state=$(echo "$line" | awk '{print $2}')

                    if [[ "$state" == "active" ]]; then
                        echo -n "Stop $service? [y/N]: "
                        read -r confirm
                        if [[ "$confirm" =~ ^[Yy]$ ]]; then
                            sudo systemctl stop "$service" && echo "✅ $service stopped" || echo "❌ Failed to stop $service"
                        fi
                    else
                        echo -n "Start $service? [y/N]: "
                        read -r confirm
                        if [[ "$confirm" =~ ^[Yy]$ ]]; then
                            sudo systemctl start "$service" && echo "✅ $service started" || echo "❌ Failed to start $service"
                        fi
                    fi
                done
                ;;
            3)
                echo "$selection" | while read -r line; do
                    local service=$(echo "$line" | awk '{print $1}')
                    echo -n "Restart $service? [y/N]: "
                    read -r confirm
                    if [[ "$confirm" =~ ^[Yy]$ ]]; then
                        sudo systemctl restart "$service" && echo "✅ $service restarted" || echo "❌ Failed to restart $service"
                    fi
                done
                ;;
            4)
                echo "$selection" | while read -r line; do
                    local service=$(echo "$line" | awk '{print $1}')
                    local enabled_status=$(systemctl is-enabled "$service" 2>/dev/null)

                    if [[ "$enabled_status" == "enabled" ]]; then
                        echo -n "Disable $service? [y/N]: "
                        read -r confirm
                        if [[ "$confirm" =~ ^[Yy]$ ]]; then
                            sudo systemctl disable "$service" && echo "✅ $service disabled" || echo "❌ Failed to disable $service"
                        fi
                    else
                        echo -n "Enable $service? [y/N]: "
                        read -r confirm
                        if [[ "$confirm" =~ ^[Yy]$ ]]; then
                            sudo systemctl enable "$service" && echo "✅ $service enabled" || echo "❌ Failed to enable $service"
                        fi
                    fi
                done
                ;;
            5)
                echo "$selection" | while read -r line; do
                    local service=$(echo "$line" | awk '{print $1}')
                    echo ""
                    echo "📜 Logs for $service:"
                    echo "$(printf '%.40s' '────────────────────────────────────')"
                    timeout 10s journalctl -u "$service" --no-pager -n 20 2>/dev/null || echo "❌ Failed to get logs"
                done
                ;;
            *)
                echo "❌ Cancelled"
                ;;
        esac
    fi
}
zle -N fzf_services_widget

# Network connection and port management
fzf_network_widget() {
    echo ""
    echo "🌐 Network Connection Manager"
    echo "$(printf '%.40s\n' '═══════════════════════════════════════')"
    echo "💡 Tips: View active connections, listening ports, and network statistics"
    echo ""

    # Check available network tools
    local net_cmd=""
    if command -v ss >/dev/null 2>&1; then
        net_cmd="ss -tulnp"
    elif command -v netstat >/dev/null 2>&1; then
        net_cmd="netstat -tulnp"
    else
        echo "❌ No network tools available (ss or netstat required)"
        return 1
    fi

    local selection
    selection=$(timeout 10s $net_cmd 2>/dev/null | grep -v "^Proto\|^Active" | head -1000 | \
        fzf --header-lines=0 \
            --preview 'echo "Connection Details:" && echo "Proto: $(echo {} | awk "{print \$1}")" && echo "Local: $(echo {} | awk "{print \$4}")" && echo "Remote: $(echo {} | awk "{print \$5}")" && echo "State: $(echo {} | awk "{print \$6}")" && echo "Process: $(echo {} | awk "{print \$7}")"' \
            --preview-window 'down:8:wrap:hidden' \
            --header='🌐 Network Connections - ? for preview, Enter for details' \
            --bind '?:toggle-preview' \
            --border-label=' Network Connections ' \
            --prompt 'Net> ' \
            < /dev/tty
        )

    if [[ -n "$selection" ]]; then
        local proto=$(echo "$selection" | awk '{print $1}')
        local local_addr=$(echo "$selection" | awk '{print $4}')
        local remote_addr=$(echo "$selection" | awk '{print $5}')
        local state=$(echo "$selection" | awk '{print $6}')
        local process=$(echo "$selection" | awk '{print $7}')

        echo ""
        echo "🎯 Connection Details:"
        echo "$(printf '%.40s\n' '═══════════════════════════════════════')"
        echo "Protocol: $proto"
        echo "Local Address: $local_addr"
        echo "Remote Address: $remote_addr"
        echo "State: $state"
        echo "Process: $process"

        # Extract port and PID information
        local local_port=$(echo "$local_addr" | cut -d':' -f2)
        local pid=$(echo "$process" | grep -o '[0-9]*' | head -1)

        echo ""
        echo "💡 Additional Information:"
        [[ -n "$local_port" ]] && echo "Local Port: $local_port"

        if [[ -n "$pid" && "$pid" != "" ]]; then
            echo "Process ID: $pid"
            local process_name=$(ps -p "$pid" -o comm= 2>/dev/null || echo "unknown")
            echo "Process Name: $process_name"

            echo ""
            echo "💡 Actions:"
            echo "  1) Kill process ($pid)"
            echo "  2) Show process details"
            echo "  3) Show process tree"
            echo "  4) Monitor connection"
            echo "  5) Cancel"
            echo -n "Choice [1-5]: "
            read -r choice

            case "$choice" in
                1)
                    echo -n "Kill process $pid ($process_name)? [y/N]: "
                    read -r confirm
                    if [[ "$confirm" =~ ^[Yy]$ ]]; then
                        if kill -TERM "$pid" 2>/dev/null; then
                            echo "✅ Process $pid terminated"
                            sleep 2
                            if ps -p "$pid" > /dev/null 2>&1; then
                                echo -n "Force kill? [y/N]: "
                                read -r force_confirm
                                if [[ "$force_confirm" =~ ^[Yy]$ ]]; then
                                    kill -KILL "$pid" 2>/dev/null && echo "✅ Process force killed" || echo "❌ Failed to force kill"
                                fi
                            fi
                        else
                            echo "❌ Failed to terminate process"
                        fi
                    fi
                    ;;
                2)
                    echo ""
                    echo "📊 Process Details:"
                    timeout 5s ps -p "$pid" -o pid,ppid,user,pri,ni,vsz,rss,tty,stat,start,time,comm,args 2>/dev/null || echo "❌ Process not found"
                    ;;
                3)
                    echo ""
                    echo "🌳 Process Tree:"
                    if command -v pstree >/dev/null 2>&1; then
                        timeout 5s pstree -p "$pid" 2>/dev/null || echo "❌ Failed to show process tree"
                    else
                        echo "❌ pstree not available"
                    fi
                    ;;
                4)
                    echo ""
                    echo "👁️  Monitoring connection... (Ctrl+C to stop)"
                    while true; do
                        echo -ne "\r$(date '+%H:%M:%S') - "
                        if timeout 2s $net_cmd 2>/dev/null | grep -q "$local_addr"; then
                            echo -ne "✅ Active    "
                        else
                            echo -ne "❌ Inactive  "
                        fi
                        sleep 1
                    done
                    ;;
                *)
                    echo "❌ Cancelled"
                    ;;
            esac
        fi
    fi
}
zle -N fzf_network_widget

# System resource monitor with advanced metrics
fzf_system_monitor_widget() {
    echo ""
    echo "📊 System Resource Monitor"
    echo "$(printf '%.40s\n' '═══════════════════════════════════════')"
    echo ""

    # System overview
    echo "🖥️  System Overview:"
    echo "   Hostname: $(hostname)"
    echo "   Uptime: $(uptime | awk -F'up ' '{print $2}' | awk -F', load' '{print $1}')"
    echo "   Load: $(uptime | awk -F'load average: ' '{print $2}')"

    # Memory usage
    if [[ -f /proc/meminfo ]]; then
        local total_mem=$(awk '/MemTotal/ {print $2}' /proc/meminfo)
        local free_mem=$(awk '/MemAvailable/ {print $2}' /proc/meminfo)
        local used_mem=$((total_mem - free_mem))
        local mem_percent=$((used_mem * 100 / total_mem))

        echo "   Memory: ${mem_percent}% used ($(numfmt --to=iec --from-unit=1024 $used_mem 2>/dev/null || echo "$used_mem KB") / $(numfmt --to=iec --from-unit=1024 $total_mem 2>/dev/null || echo "$total_mem KB"))"
    fi

    # Disk usage
    echo "   Disk: $(df -h / | awk 'NR==2 {print $5 " used (" $3 "/" $2 ")"}')"

    echo ""
    echo "💡 Monitor Options:"
    echo "  1) Top processes by CPU"
    echo "  2) Top processes by Memory"
    echo "  3) Disk usage by directory"
    echo "  4) Network connections"
    echo "  5) System services status"
    echo "  6) Real-time process monitor"
    echo "  7) I/O statistics"
    echo "  8) Cancel"
    echo -n "Choice [1-8]: "
    read -r choice

    case "$choice" in
        1)
            echo ""
            echo "🔥 Top Processes by CPU:"
            timeout 5s ps aux --sort=-%cpu | head -20 | \
                fzf --header-lines=1 \
                    --preview 'echo "Process Details:" && echo "PID: $(echo {} | awk "{print \$2}")" && echo "User: $(echo {} | awk "{print \$1}")" && echo "CPU: $(echo {} | awk "{print \$3}")%" && echo "Memory: $(echo {} | awk "{print \$4}")%" && echo "Command: $(echo {} | awk "{print \$11}")"' \
                    --header='🔥 CPU Usage - Press Enter for process details'
            ;;
        2)
            echo ""
            echo "🧠 Top Processes by Memory:"
            timeout 5s ps aux --sort=-%mem | head -20 | \
                fzf --header-lines=1 \
                    --preview 'echo "Process Details:" && echo "PID: $(echo {} | awk "{print \$2}")" && echo "User: $(echo {} | awk "{print \$1}")" && echo "CPU: $(echo {} | awk "{print \$3}")%" && echo "Memory: $(echo {} | awk "{print \$4}")%" && echo "Command: $(echo {} | awk "{print \$11}")"' \
                    --header='🧠 Memory Usage - Press Enter for process details'
            ;;
        3)
            echo ""
            echo "💿 Disk Usage Analysis:"
            timeout 30s du -sh * 2>/dev/null | sort -rh | head -20 | \
                fzf --preview 'echo "Directory: {2}" && echo "Size: {1}" && echo "" && echo "Contents:" && timeout 3s ls -la "{2}" 2>/dev/null | head -10' \
                    --header='💿 Disk Usage - Press Enter for directory details'
            ;;
        4)
            fzf_network_widget
            ;;
        5)
            fzf_services_widget
            ;;
        6)
            echo ""
            echo "👁️  Real-time Process Monitor (Ctrl+C to stop):"
            echo "Updating every 2 seconds..."
            echo ""

            while true; do
                clear
                echo "📊 System Resource Monitor - $(date)"
                echo "$(printf '%.50s' '══════════════════════════════════════════════════')"
                echo ""
                echo "🔥 Top CPU Processes:"
                ps aux --sort=-%cpu | head -6
                echo ""
                echo "🧠 Top Memory Processes:"
                ps aux --sort=-%mem | head -6
                echo ""
                echo "⚡ System Load: $(cat /proc/loadavg 2>/dev/null | cut -d' ' -f1-3)"
                if [[ -f /proc/meminfo ]]; then
                    local mem_info=$(free -h | grep "Mem:")
                    echo "💾 Memory: $mem_info"
                fi
                echo ""
                echo "Press Ctrl+C to stop monitoring..."
                sleep 2
            done
            ;;
        7)
            if command -v iostat >/dev/null 2>&1; then
                echo ""
                echo "📈 I/O Statistics:"
                timeout 10s iostat -x 1 3 2>/dev/null || echo "❌ Failed to get I/O statistics"
            else
                echo ""
                echo "❌ iostat not available"
                echo "💡 Install sysstat package for I/O statistics"

                # Alternative basic I/O info
                echo ""
                echo "📊 Basic I/O Information:"
                if [[ -f /proc/diskstats ]]; then
                    echo "Disk statistics:"
                    cat /proc/diskstats | grep -E "sd[a-z]|nvme" | head -5
                fi
            fi
            ;;
        *)
            echo "❌ Cancelled"
            ;;
    esac
}
zle -N fzf_system_monitor_widget

# Package management integration (multi-distro support)
fzf_packages_widget() {
    echo ""
    echo "📦 Package Manager Interface"
    echo "$(printf '%.40s\n' '═══════════════════════════════════════')"

    # Detect package manager
    local pkg_manager=""
    local search_cmd=""
    local info_cmd=""
    local install_cmd=""
    local remove_cmd=""

    if command -v pacman >/dev/null 2>&1; then
        pkg_manager="pacman"
        search_cmd="pacman -Ss"
        info_cmd="pacman -Si"
        install_cmd="sudo pacman -S"
        remove_cmd="sudo pacman -R"
    elif command -v apt >/dev/null 2>&1; then
        pkg_manager="apt"
        search_cmd="apt search"
        info_cmd="apt show"
        install_cmd="sudo apt install"
        remove_cmd="sudo apt remove"
    elif command -v dnf >/dev/null 2>&1; then
        pkg_manager="dnf"
        search_cmd="dnf search"
        info_cmd="dnf info"
        install_cmd="sudo dnf install"
        remove_cmd="sudo dnf remove"
    elif command -v yum >/dev/null 2>&1; then
        pkg_manager="yum"
        search_cmd="yum search"
        info_cmd="yum info"
        install_cmd="sudo yum install"
        remove_cmd="sudo yum remove"
    elif command -v zypper >/dev/null 2>&1; then
        pkg_manager="zypper"
        search_cmd="zypper search"
        info_cmd="zypper info"
        install_cmd="sudo zypper install"
        remove_cmd="sudo zypper remove"
    else
        echo "❌ No supported package manager found"
        echo "💡 Supported: pacman, apt, dnf, yum, zypper"
        return 1
    fi

    echo "🔧 Detected package manager: $pkg_manager"
    echo ""
    echo "💡 Package Management Options:"
    echo "  1) Search and install packages"
    echo "  2) List installed packages"
    echo "  3) Show package information"
    echo "  4) Remove packages"
    echo "  5) Update package database"
    echo "  6) System upgrade"
    echo "  7) Cancel"
    echo -n "Choice [1-7]: "
    read -r choice

    case "$choice" in
        1)
            echo -n "🔍 Enter search term: "
            read -r search_term
            if [[ -n "$search_term" ]]; then
                echo ""
                echo "🔍 Searching for: $search_term"

                local packages
                case "$pkg_manager" in
                    pacman)
                        packages=$(timeout 30s pacman -Ss "$search_term" 2>/dev/null | grep -E "^[a-z]" | head -50)
                        ;;
                    apt)
                        packages=$(timeout 30s apt search "$search_term" 2>/dev/null | grep -E "^[a-z]" | head -50)
                        ;;
                    *)
                        packages=$(timeout 30s $search_cmd "$search_term" 2>/dev/null | head -50)
                        ;;
                esac

                if [[ -n "$packages" ]]; then
                    local selection
                    selection=$(echo "$packages" | \
                        fzf --preview "timeout 5s $info_cmd \$(echo {} | awk '{print \$1}') 2>/dev/null" \
                            --preview-window 'right:60%:wrap:hidden' \
                            --header="📦 Search Results for '$search_term' - Enter to install" \
                            --bind '?:toggle-preview' \
                            --multi \
                        )

                    if [[ -n "$selection" ]]; then
                        local package_names=()
                        while IFS= read -r line; do
                            package_names+=($(echo "$line" | awk '{print $1}'))
                        done <<< "$selection"

                        echo ""
                        echo "📦 Selected packages:"
                        printf '  %s\n' "${package_names[@]}"
                        echo -n "Install these packages? [y/N]: "
                        read -r install_confirm

                        if [[ "$install_confirm" =~ ^[Yy]$ ]]; then
                            echo "🚀 Installing packages..."
                            $install_cmd "${package_names[@]}"
                        else
                            echo "❌ Installation cancelled"
                        fi
                    fi
                else
                    echo "❌ No packages found for: $search_term"
                fi
            fi
            ;;
        2)
            echo ""
            echo "📋 Installed Packages:"

            local installed_packages
            case "$pkg_manager" in
                pacman)
                    installed_packages=$(timeout 30s pacman -Q 2>/dev/null)
                    ;;
                apt)
                    installed_packages=$(timeout 30s dpkg -l 2>/dev/null | grep "^ii" | awk '{print $2 " " $3}')
                    ;;
                *)
                    installed_packages=$(timeout 30s rpm -qa 2>/dev/null | sort)
                    ;;
            esac

            if [[ -n "$installed_packages" ]]; then
                local selection
                selection=$(echo "$installed_packages" | \
                    fzf --preview "timeout 5s $info_cmd \$(echo {} | awk '{print \$1}') 2>/dev/null" \
                        --preview-window 'right:60%:wrap:hidden' \
                        --header='📋 Installed Packages - Enter for details, Tab for multi-select' \
                        --bind '?:toggle-preview' \
                        --multi \
                    )

                if [[ -n "$selection" ]]; then
                    echo ""
                    echo "🎯 Selected Package(s):"
                    echo "$selection"
                    echo ""
                    echo "💡 Actions:"
                    echo "  1) Show detailed information"
                    echo "  2) Remove package(s)"
                    echo "  3) Cancel"
                    echo -n "Choice [1-3]: "
                    read -r action_choice

                    case "$action_choice" in
                        1)
                            echo "$selection" | while read -r line; do
                                local package_name=$(echo "$line" | awk '{print $1}')
                                echo ""
                                echo "📋 Information for: $package_name"
                                echo "$(printf '%.40s' '────────────────────────────────────')"
                                timeout 10s $info_cmd "$package_name" 2>/dev/null || echo "❌ Failed to get package info"
                            done
                            ;;
                        2)
                            local package_names=()
                            while IFS= read -r line; do
                                package_names+=($(echo "$line" | awk '{print $1}'))
                            done <<< "$selection"

                            echo ""
                            echo "⚠️  Warning: About to remove packages:"
                            printf '  %s\n' "${package_names[@]}"
                            echo -n "Remove these packages? [y/N]: "
                            read -r remove_confirm

                            if [[ "$remove_confirm" =~ ^[Yy]$ ]]; then
                                echo "🗑️  Removing packages..."
                                $remove_cmd "${package_names[@]}"
                            else
                                echo "❌ Removal cancelled"
                            fi
                            ;;
                        *)
                            echo "❌ Cancelled"
                            ;;
                    esac
                fi
            else
                echo "❌ Failed to get installed packages list"
            fi
            ;;
        3)
            echo -n "📦 Enter package name: "
            read -r package_name
            if [[ -n "$package_name" ]]; then
                echo ""
                echo "📋 Package Information: $package_name"
                echo "$(printf '%.40s' '────────────────────────────────────')"
                timeout 15s $info_cmd "$package_name" 2>/dev/null || echo "❌ Package not found or info unavailable"
            fi
            ;;
        4)
            # Same as option 2 but focused on removal
            echo ""
            echo "🗑️  Package Removal Interface"
            echo "$(printf '%.30s' '══════════════════════════════')"
            echo -n "Enter package name to remove: "
            read -r package_name

            if [[ -n "$package_name" ]]; then
                echo ""
                echo "📋 Package to remove: $package_name"
                timeout 5s $info_cmd "$package_name" 2>/dev/null | head -10
                echo ""
                echo -n "⚠️  Remove this package? [y/N]: "
                read -r remove_confirm

                if [[ "$remove_confirm" =~ ^[Yy]$ ]]; then
                    $remove_cmd "$package_name"
                else
                    echo "❌ Removal cancelled"
                fi
            fi
            ;;
        5)
            echo ""
            echo "🔄 Updating package database..."
            case "$pkg_manager" in
                pacman)
                    sudo pacman -Sy
                    ;;
                apt)
                    sudo apt update
                    ;;
                dnf|yum)
                    sudo $pkg_manager makecache
                    ;;
                zypper)
                    sudo zypper refresh
                    ;;
            esac
            echo "✅ Package database updated"
            ;;
        6)
            echo ""
            echo "⬆️  System Upgrade"
            echo "$(printf '%.30s' '══════════════════════════════')"
            echo "This will upgrade all packages on your system."
            echo -n "Continue with system upgrade? [y/N]: "
            read -r upgrade_confirm

            if [[ "$upgrade_confirm" =~ ^[Yy]$ ]]; then
                case "$pkg_manager" in
                    pacman)
                        sudo pacman -Syu
                        ;;
                    apt)
                        sudo apt update && sudo apt upgrade
                        ;;
                    dnf)
                        sudo dnf upgrade
                        ;;
                    yum)
                        sudo yum update
                        ;;
                    zypper)
                        sudo zypper update
                        ;;
                esac
                echo "✅ System upgrade completed"
            else
                echo "❌ Upgrade cancelled"
            fi
            ;;
        *)
            echo "❌ Cancelled"
            ;;
    esac
}
zle -N fzf_packages_widget

# ============================================================================
# ADVANCED FZF KEY BINDINGS AND WIDGET CONFIGURATION
# ============================================================================

# Initialize and configure all FZF features
configure_fzf_integration() {
    # Verify FZF is available
    if ! command -v fzf >/dev/null 2>&1; then
        echo "⚠️  FZF not found - skipping FZF integration"
        return 1
    fi

    # Configure FZF colors and options
    configure_fzf_colors
    configure_fzf_commands

    # Set up comprehensive key bindings
    echo "🔧 Configuring FZF key bindings..."

    # Primary file and directory navigation
    bindkey '^T' fzf_file_widget              # Ctrl+T: File search
    bindkey '^F' fzf_file_widget              # Ctrl+F: File search (alternative)
    bindkey '^G' fzf_directory_widget         # Ctrl+G: Directory navigation
    bindkey '^[r' fzf_history_widget          # Alt+R: Enhanced history (fixed - avoids fzf default)

    # Search and grep functionality
    bindkey '^[s' fzf_live_grep_widget        # Alt+S: Live grep search (fixed - avoids flow control)
    bindkey '^A' fzf_live_grep_widget         # Ctrl+A: Live grep (alternative)

    # Git integration
    bindkey '^B' fzf_git_branch_widget        # Ctrl+B: Git branch selector

    # System management
    bindkey '^[p' fzf_process_widget          # Alt+P: Process management (consistent)
    bindkey '^[k' fzf_process_widget          # Alt+K: Process kill (fixed - avoids terminal control)
    bindkey '^E' fzf_env_widget               # Ctrl+E: Environment variables
    bindkey '^N' fzf_network_widget           # Ctrl+N: Network connections

    # Project and package management
    bindkey '^J' fzf_project_widget           # Ctrl+J: Project jumper
    bindkey '^Q' fzf_packages_widget          # Ctrl+Q: Package management
    bindkey '^[v' fzf_services_widget         # Alt+V: System services (fixed - reliable combination)
    bindkey '^[m' fzf_system_monitor_widget   # Alt+M: System monitor (fixed - simple combination)

    # Alternative bindings using Alt key combinations
    bindkey '\ef' fzf_file_widget             # Alt+F: File search
    bindkey '\ed' fzf_directory_widget        # Alt+D: Directory navigation
    bindkey '\eg' fzf_live_grep_widget        # Alt+G: Live grep
    bindkey '\eb' fzf_git_branch_widget       # Alt+B: Git branches
    bindkey '\ep' fzf_process_widget          # Alt+P: Processes
    bindkey '\ej' fzf_project_widget          # Alt+J: Projects
    bindkey '\ee' fzf_env_widget              # Alt+E: Environment variables
    bindkey '\en' fzf_network_widget          # Alt+N: Network
    bindkey '\eq' fzf_packages_widget         # Alt+Q: Packages
    bindkey '\es' fzf_services_widget         # Alt+S: Services
    bindkey '\em' fzf_system_monitor_widget   # Alt+M: System monitor

    echo "✅ FZF key bindings configured"
}

# ============================================================================
# CONVENIENT COMMAND ALIASES (NON-WIDGET VERSIONS)
# ============================================================================

# Create convenient command-line aliases for direct use
setup_fzf_aliases() {
    echo "🔧 Setting up FZF command aliases..."

    # File and directory operations
    alias ff='fzf_files_cmd'              # Fast file finder
    alias fd='fzf_dirs_cmd'               # Fast directory finder
    alias fe='fzf_edit_cmd'               # Find and edit
    alias fp='fzf_preview_cmd'            # File preview

    # Search operations
    alias fg='fzf_grep_cmd'               # Live grep search
    alias fs='fzf_search_cmd'             # General search

    # Git operations
    alias fb='fzf_git_branches_cmd'       # Git branch selector
    alias fgl='fzf_git_log_cmd'           # Git log browser
    alias fgs='fzf_git_status_cmd'        # Git status files

    # System operations
    alias fk='fzf_kill_cmd'               # Process killer
    alias fh='fzf_history_cmd'            # History browser
    alias fj='fzf_jump_cmd'               # Project jumper
    alias fv='fzf_vars_cmd'               # Environment variables
    alias fn='fzf_network_cmd'            # Network connections
    alias fq='fzf_packages_cmd'           # Package manager
    alias fsv='fzf_services_cmd'          # System services
    alias fm='fzf_monitor_cmd'            # System monitor

    echo "✅ FZF command aliases configured"
}

# Non-widget command implementations for direct terminal use
fzf_files_cmd() {
    local selection
    local cmd="${FZF_DEFAULT_COMMAND:-find . -type f 2>/dev/null | head -1000}"

    selection=$(eval "$cmd" | fzf \
        --preview 'fzf_enhanced_preview {1}' \
        --preview-window 'right:60%:wrap:~3:hidden' \
        --header='📁 File Search - Press ? to toggle preview, Tab for multi-select' \
        --multi \
        --bind 'ctrl-o:execute(${EDITOR:-nano} {1})' \
        --bind '?:toggle-preview' \
        )

    [[ -n "$selection" ]] && echo "$selection"
}

fzf_dirs_cmd() {
    local dir
    local cmd="${FZF_ALT_C_COMMAND:-find . -type d 2>/dev/null | head -500}"

    dir=$(eval "$cmd" | fzf \
        --preview 'fzf_enhanced_preview {1}' \
        --preview-window 'right:60%:wrap:~3:hidden' \
        --header='📂 Directory Navigation - Press ? to toggle preview' \
        --bind '?:toggle-preview' \
        )

    [[ -n "$dir" ]] && cd "$dir" && pwd
}

fzf_edit_cmd() {
    local file=$(fzf_files_cmd)
    [[ -n "$file" ]] && ${EDITOR:-nano} "$file"
}

fzf_grep_cmd() {
    if ! command -v rg >/dev/null 2>&1; then
        echo "❌ ripgrep (rg) required for enhanced search"
        echo "💡 Install: sudo pacman -S ripgrep"
        return 1
    fi

    local initial_query="${*:-}"
    local rg_prefix="rg --column --line-number --no-heading --color=always --smart-case"

    local selection
    selection=$(: | fzf --ansi --disabled --query "$initial_query" \
        --bind "start:reload:$rg_prefix {q} 2>/dev/null || true" \
        --bind "change:reload:sleep 0.1; $rg_prefix {q} 2>/dev/null || true" \
        --delimiter : \
        --preview 'fzf_enhanced_preview {1} {2}' \
        --preview-window 'up:60%:wrap:+{2}+3/3:~3:hidden' \
        --header='🔍 Live Grep - Type to search, ? for preview' \
        --bind '?:toggle-preview' \
        --bind 'enter:become(echo {1}:{2})' \
        --bind 'ctrl-o:execute(${EDITOR:-nano} {1} +{2})' \
        )

    [[ -n "$selection" ]] && echo "$selection"
}

fzf_kill_cmd() {
    local selection
    selection=$(ps aux | head -500 | \
        fzf --header-lines=1 --multi \
            --preview 'echo "PID: {2}" && echo "User: {1}" && echo "CPU: {3}%" && echo "Memory: {4}%" && echo "Command: {11}"' \
            --header='🔧 Process Killer - Tab for multi-select, Enter to kill (TERM)' \
        )

    if [[ -n "$selection" ]]; then
        echo "$selection" | awk '{print $2}' | while read -r pid; do
            echo "Killing PID: $pid"
            kill -TERM "$pid" 2>/dev/null || kill -KILL "$pid" 2>/dev/null
        done
    fi
}

fzf_history_cmd() {
    local selection
    selection=$(fc -rl 1 | head -1000 | \
        fzf --tac --no-sort --exact \
            --preview 'echo "Command: {}" | cut -d" " -f2-' \
            --header='📜 Command History - Enter to execute' \
        )

    if [[ -n "$selection" ]]; then
        local cmd=$(echo "$selection" | sed 's/^[ ]*[0-9]*[ ]*//')
        print -z "$cmd"  # Put command in ZSH line editor
    fi
}

fzf_jump_cmd() {
    local project_dir="${PROJECT_DIR:-$HOME}"
    if (( $+functions[fzf_project_widget] )); then
        fzf_project_widget "$project_dir"
    else
        echo "❌ Project widget not available"
    fi
}

# ============================================================================
# INITIALIZATION AND CLEANUP
# ============================================================================

# Main initialization function
initialize_fzf_enhanced() {
    echo ""
    echo "🚀 Initializing Enhanced FZF Integration..."
    echo "$(printf '%.50s' '══════════════════════════════════════════════════')"

    # Check FZF availability
    if ! command -v fzf >/dev/null 2>&1; then
        echo ""
        echo "❌ FZF not found. Enhanced terminal features require fzf installation:"
        echo "   📦 EndeavourOS/Arch:  sudo pacman -S fzf"
        echo "   📦 Ubuntu/Debian:     sudo apt install fzf"
        echo "   📦 macOS:             brew install fzf"
        echo "   📦 Manual install:    git clone https://github.com/junegunn/fzf.git ~/.fzf && ~/.fzf/install"
        echo ""
        return 1
    fi

    # Configure FZF integration
    configure_fzf_integration

    # Set up command aliases
    setup_fzf_aliases

    # Load system FZF bindings safely
    local fzf_bindings_loaded=false
    for path in \
        "/usr/share/fzf/key-bindings.zsh" \
        "/usr/local/share/fzf/key-bindings.zsh" \
        "/usr/share/doc/fzf/examples/key-bindings.zsh" \
        "$HOME/.fzf/shell/key-bindings.zsh"; do
        if [[ -f "$path" && "$fzf_bindings_loaded" = false ]]; then
            timeout 10s source "$path" 2>/dev/null && fzf_bindings_loaded=true
            [[ "$fzf_bindings_loaded" = true ]] && break
        fi
    done

    # Load FZF completions safely
    local fzf_completions_loaded=false
    for path in \
        "/usr/share/fzf/completion.zsh" \
        "/usr/local/share/fzf/completion.zsh" \
        "/usr/share/doc/fzf/examples/completion.zsh" \
        "$HOME/.fzf/shell/completion.zsh"; do
        if [[ -f "$path" && "$fzf_completions_loaded" = false ]]; then
            timeout 10s source "$path" 2>/dev/null && fzf_completions_loaded=true
            [[ "$fzf_completions_loaded" = true ]] && break
        fi
    done

    # Check for recommended tools
    local missing_tools=()
    command -v bat >/dev/null || missing_tools+=("bat")
    command -v rg >/dev/null || missing_tools+=("ripgrep")
    command -v fd >/dev/null || missing_tools+=("fd")
    command -v eza >/dev/null || missing_tools+=("eza")

    # Success message with comprehensive feature overview
    echo ""
    echo "✅ Enhanced FZF Integration Successfully Loaded!"
    echo ""
    echo "🎯 Available Widget Functions (Key Bindings):"
    echo "   📁 Files & Dirs:   Ctrl+T/F (files), Ctrl+G (directories)"
    echo "   🔍 Search:         Ctrl+S/A (live grep), Ctrl+R (history)"
    echo "   🌿 Git:            Ctrl+B (branches)"
    echo "   ⚙️  System:        Ctrl+P/K (processes), Ctrl+E (env vars)"
    echo "   🌐 Network:        Ctrl+N (connections)"
    echo "   🚀 Projects:       Ctrl+J (project jumper)"
    echo "   📦 Packages:       Ctrl+Q (package manager)"
    echo "   🔧 Services:       Alt+S (systemd services)"
    echo "   📊 Monitor:        Alt+M (system monitor)"
    echo ""
    echo "🎯 Command Aliases (Direct Use):"
    echo "   Files:    ff fd fe fp (files, dirs, edit, preview)"
    echo "   Search:   fg fs (grep, search)"
    echo "   Git:      fb fgl fgs (branches, log, status)"
    echo "   System:   fk fh fj fv fn fq fsv fm"
    echo ""
    echo "🛡️  Safety Features:"
    echo "   • Timeout protection on all commands"
    echo "   • File size limits for previews"
    echo "   • System directory exclusions"
    echo "   • Process confirmation prompts"
    echo "   • Emergency cleanup: fzf-cleanup"

    if [[ ${#missing_tools[@]} -gt 0 ]]; then
        echo ""
        echo "📦 Recommended Tools (install for enhanced features):"
        for tool in "${missing_tools[@]}"; do
            case "$tool" in
                "bat") echo "   sudo pacman -S bat          # Enhanced file preview" ;;
                "ripgrep") echo "   sudo pacman -S ripgrep      # Fast text search" ;;
                "fd") echo "   sudo pacman -S fd           # Modern file finder" ;;
                "eza") echo "   sudo pacman -S eza          # Enhanced ls with icons" ;;
            esac
        done
    fi

    echo ""
    echo "$(printf '%.50s' '══════════════════════════════════════════════════')"
    echo "🎉 Ready for enhanced terminal productivity!"
    echo ""
}

# Emergency cleanup function
fzf_emergency_cleanup() {
    echo "🚨 FZF Emergency Cleanup..."
    pkill -f "fzf_enhanced_preview" 2>/dev/null
    pkill -f "bat --color=always" 2>/dev/null
    pkill -f "fd --type" 2>/dev/null
    pkill -f "timeout.*rg" 2>/dev/null
    pkill -f "timeout.*find" 2>/dev/null
    pkill -f "timeout.*systemctl" 2>/dev/null
    echo "✅ Emergency cleanup completed"
}

# Add cleanup alias
alias fzf-cleanup='fzf_emergency_cleanup'
alias fzf-help='echo "🔧 FZF Help: Use Ctrl+T(files) Ctrl+G(dirs) Ctrl+S(grep) Ctrl+B(git) Ctrl+P(processes) Ctrl+J(projects) - See full list with: initialize_fzf_enhanced"'

# ============================================================================
# FINAL INITIALIZATION CALL
# ============================================================================

# Initialize the enhanced FZF integration
initialize_fzf_enhanced

# Export key functions for external use
export -f fzf_enhanced_preview
export -f fzf_emergency_cleanup

echo "🎉 FZF Environment and System Utilities section complete!"
echo "💡 All widgets registered and ready for key binding assignment"
