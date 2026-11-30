. "$HOME/.cargo/env"
# NOTE: non-interactive ssh (bench → herdr/mosh) only reads .zshenv.
export PATH="$HOME/.local/bin:/opt/homebrew/bin:$PATH"
# Claude Code's logs and metrics name the node by its key, as the spans do (4esv/aesv.io#1185)
[ -r "$HOME/.local/state/aesv/node" ] && export OTEL_RESOURCE_ATTRIBUTES="aesv.node=$(<"$HOME/.local/state/aesv/node")"
[ -f "$HOME/.zshenv.local" ] && . "$HOME/.zshenv.local"
