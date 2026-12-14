# darkmode syncs tmux, nvim and ls/jq colours with the macOS appearance.
# It drives tmux, so only load it in shells running inside tmux.
load-darkmode() {
	[[ -n "${TMUX:-}" ]] || {
		dbg "Not inside tmux, so don't load darkmode."
		return 0
	}
	source "$HOME/bin/darkmode"
}
