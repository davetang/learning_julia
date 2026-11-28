#!/usr/bin/env bash
#
# setup.sh — install Julia the officially recommended way, via Juliaup.
#
# Juliaup (https://github.com/JuliaLang/juliaup) is the official Julia version
# manager, recommended on https://julialang.org/downloads/. It installs
# into your home directory (no sudo), manages multiple Julia versions side by
# side, and keeps them updated. Avoid distro packages (apt, etc.): they are
# often outdated or built differently from the official binaries.
#
# Usage:
#   ./setup.sh             # install Juliaup + the latest stable Julia
#   ./setup.sh --lts       # also install the Long-Term Support release
#
# Re-running is safe: if Juliaup is already installed it just updates.

set -euo pipefail

JULIAUP_BIN="${HOME}/.juliaup/bin"
INSTALL_LTS=no

for arg in "$@"; do
    case "$arg" in
        --lts) INSTALL_LTS=yes ;;
        -h|--help) sed -n '2,15p' "$0"; exit 0 ;;
        *) echo "Unknown option: $arg" >&2; exit 1 ;;
    esac
done

log() { printf '\n==> %s\n' "$*"; }

# --- Prerequisites ----------------------------------------------------------
if ! command -v curl >/dev/null 2>&1; then
    echo "Error: curl is required. Install it first, e.g. 'sudo apt install curl'." >&2
    exit 1
fi

# --- Install or update Juliaup ---------------------------------------------
if command -v juliaup >/dev/null 2>&1 || [[ -x "${JULIAUP_BIN}/juliaup" ]]; then
    log "Juliaup already installed; updating it"
    export PATH="${JULIAUP_BIN}:${PATH}"
    juliaup self update || true   # no-op if Juliaup was installed by a package manager
    juliaup update
else
    log "Installing Juliaup (official installer from install.julialang.org)"
    # -y               : accept defaults, non-interactive
    # --add-to-path=yes: add ~/.juliaup/bin to your shell startup files
    # The installer also installs the current stable Julia as the default.
    curl -fsSL https://install.julialang.org | sh -s -- --yes --add-to-path=yes
    export PATH="${JULIAUP_BIN}:${PATH}"
fi

# Make sure the latest stable release is present and is the default.
juliaup add release 2>/dev/null || true
juliaup default release

if [[ "$INSTALL_LTS" == yes ]]; then
    log "Installing the LTS channel (run it with: julia +lts)"
    juliaup add lts 2>/dev/null || true
fi

# --- Verify -----------------------------------------------------------------
log "Installed Julia channels"
juliaup status

log "Smoke test"
julia --version
julia --startup-file=no -e 'println("Hello from Julia ", VERSION, " on ", Sys.MACHINE, " with ", Threads.nthreads(), " thread(s)")'

# --- Next steps -------------------------------------------------------------
cat <<'EOF'

==> Done!

Open a NEW terminal (or run: source ~/.bashrc) so `julia` is on your PATH, then:

  julia                       # start the REPL
                              #   ]  -> package mode (add Example, status, ...)
                              #   ?  -> help mode    ;  -> shell mode
                              #   Backspace returns to julia> ; Ctrl-D exits

  julia script.jl             # run a script
  julia --threads=auto        # use all CPU cores

Useful Juliaup commands:
  juliaup status              # list installed versions
  juliaup update              # update all installed versions
  juliaup add lts             # add another version; run it with: julia +lts

Recommended for learning:
  * Use a project environment per project:   julia --project=.   then ] activate .
  * Install Revise.jl in your default env so code edits reload automatically:
        julia -e 'using Pkg; Pkg.add("Revise")'
  * Editor: VS Code + the "Julia" extension (julia-vscode.org)
  * Docs: https://docs.julialang.org   Tutorials: https://julialang.org/learning/
EOF
