#!/usr/bin/env bash

# Run inside Herdr's popup (not fzf's tmux popup).
if [[ -z ${HERDR_SOCKET_PATH:-} ]]; then
  printf 'Open this picker from a Herdr workspace.\n' >&2
  exit 1
fi

notice() {
  printf '%s Press Enter to return. ' "$1" >/dev/tty
  IFS= read -r </dev/tty || true
}

case ${1:-} in
  list)
    shift
    # Keep the source and undecorated target in hidden fields.
    exec sesh list --no-cache --icons --format $'{source}\t{session}\t{name}' "$@"
    ;;
  find)
    fd --print0 -H -d 2 -t d -E .Trash . "$HOME" |
      while IFS= read -r -d '' dir; do
        [[ $dir != *$'\t'* && $dir != *$'\n'* ]] || continue
        printf 'directory\t%s\t~/%s\n' "$dir" "${dir#"$HOME"/}"
      done
    exit
    ;;
  close)
    # Sesh 2.36 uses `tmux` as its source tag for live sessions, even in Herdr.
    if [[ ${2:-} != tmux || -z ${3:-} ]]; then
      notice 'Only running workspaces can be closed.'
      exit
    fi
    herdr=${HERDR_BIN_PATH:-herdr}
    workspaces=$("$herdr" workspace list) || exit 1
    if ! id=$(jq -er --arg label "$3" '
      [.result.workspaces[] | select(.label == $label)]
      | select(length == 1) | .[0].workspace_id
    ' <<<"$workspaces"); then
      notice 'No unique Herdr workspace matches this entry.'
      exit
    fi
    printf 'Close Herdr workspace %q and stop its panes? [y/N] ' "$3" >/dev/tty
    IFS= read -r answer </dev/tty || exit 0
    if [[ $answer == [yY] ]] && ! "$herdr" workspace close "$id" >/dev/null; then
      notice 'Herdr could not close this workspace.'
    fi
    exit
    ;;
esac

export HERDR_SESH_PICKER_SCRIPT=${BASH_SOURCE[0]}
pick=$(
  bash "$HERDR_SESH_PICKER_SCRIPT" list |
    fzf --with-shell 'bash -c' --no-popup --no-sort --ansi --border=rounded \
      --delimiter '\t' --with-nth 3 --accept-nth 2 \
      --border-label ' sesh ' --prompt '⚡  ' \
      --header $'^A all  ^T workspaces  ^G configs\n^X zoxide  ^D close  ^F find' \
      --bind 'tab:down,btab:up' \
      --bind 'ctrl-a:change-prompt(⚡  )+reload(bash "$HERDR_SESH_PICKER_SCRIPT" list)' \
      --bind 'ctrl-t:change-prompt(🪟  )+reload(bash "$HERDR_SESH_PICKER_SCRIPT" list -t)' \
      --bind 'ctrl-g:change-prompt(⚙️  )+reload(bash "$HERDR_SESH_PICKER_SCRIPT" list -c)' \
      --bind 'ctrl-x:change-prompt(📁  )+reload(bash "$HERDR_SESH_PICKER_SCRIPT" list -z)' \
      --bind 'ctrl-f:change-prompt(🔎  )+reload(bash "$HERDR_SESH_PICKER_SCRIPT" find)' \
      --bind 'ctrl-d:execute(bash "$HERDR_SESH_PICKER_SCRIPT" close {1} {2})+change-prompt(⚡  )+reload(bash "$HERDR_SESH_PICKER_SCRIPT" list)' \
      --preview-window 'right:55%' --preview 'sesh preview -- {2}'
) || exit 0
[[ -n $pick ]] || exit 0
exec sesh connect -- "$pick"
