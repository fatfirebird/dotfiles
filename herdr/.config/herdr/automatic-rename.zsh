# Source the enabled plugin's zsh hook only in a Herdr pane.
if [[ -n ${HERDR_PANE_ID:-} && -z ${TMUX:-} ]]; then
  () {
    local hook
    hook=$(
      command "${HERDR_BIN_PATH:-herdr}" plugin list --json 2>/dev/null |
        command jq -er 'first(.result.plugins[]
          | select(.plugin_id == "herdr-automatic-rename" and .enabled)
          | .source.managed_path // empty)
          | . + "/shell/hook.zsh"' 2>/dev/null
    ) || return 0
    if [[ -r $hook ]]; then
      source "$hook"
    fi
  }
fi
