PACKAGES ?= agents herdr kitty nvim opencode pi sway tmux workmux yazi
STOW_TARGET ?= $(HOME)
STOW_FLAGS ?=

.PHONY: stow
stow:
	stow --dir="$(CURDIR)" --target="$(STOW_TARGET)" --no-folding \
		--ignore='(^|/)\.env(\..*)?$$' --ignore='(^|/)package-lock\.json$$' \
		$(STOW_FLAGS) $(PACKAGES)
