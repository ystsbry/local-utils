BASHRC ?= $(HOME)/.bashrc
BASH_DIR ?= $(HOME)/.config/bash
BIN_DIR ?= /usr/local/bin
SUDO ?= sudo
FUNC_DIR := $(CURDIR)/func
CMD_DIR := $(CURDIR)/cmd
HASH := \#
MARKER := $(HASH) >>> local-utils bash loader >>>
END_MARKER := $(HASH) <<< local-utils bash loader <<<

.PHONY: install uninstall copy-func remove-func install-cmd uninstall-cmd

install: copy-func install-cmd
	@if grep -qF '$(MARKER)' '$(BASHRC)' 2>/dev/null; then \
		echo "already installed in $(BASHRC)"; \
	else \
		{ \
			echo ''; \
			echo '$(MARKER)'; \
			echo 'if [ -d "$$HOME/.config/bash" ]; then'; \
			echo '  for f in "$$HOME/.config/bash"/*.sh; do'; \
			echo '    [ -r "$$f" ] && source "$$f"'; \
			echo '  done'; \
			echo '  unset f'; \
			echo 'fi'; \
			echo '$(END_MARKER)'; \
		} >> '$(BASHRC)'; \
		echo "installed to $(BASHRC)"; \
	fi

copy-func:
	@mkdir -p '$(BASH_DIR)'
	@for f in $(FUNC_DIR)/*.sh; do \
		[ -e "$$f" ] || continue; \
		cp -f "$$f" '$(BASH_DIR)/'; \
		echo "copied $$f -> $(BASH_DIR)/"; \
	done

install-cmd:
	@$(SUDO) mkdir -p '$(BIN_DIR)'
	@for f in $(CMD_DIR)/*; do \
		[ -f "$$f" ] || continue; \
		$(SUDO) install -m 0755 "$$f" '$(BIN_DIR)/'; \
		echo "installed $$f -> $(BIN_DIR)/"; \
	done

uninstall: remove-func uninstall-cmd
	@if grep -qF '$(MARKER)' '$(BASHRC)' 2>/dev/null; then \
		sed -i '\|$(MARKER)|,\|$(END_MARKER)|d' '$(BASHRC)'; \
		echo "uninstalled from $(BASHRC)"; \
	else \
		echo "not installed in $(BASHRC)"; \
	fi

remove-func:
	@for f in $(FUNC_DIR)/*.sh; do \
		[ -e "$$f" ] || continue; \
		target='$(BASH_DIR)/'"$$(basename "$$f")"; \
		if [ -f "$$target" ]; then \
			rm -f "$$target"; \
			echo "removed $$target"; \
		fi; \
	done

uninstall-cmd:
	@for f in $(CMD_DIR)/*; do \
		[ -f "$$f" ] || continue; \
		target='$(BIN_DIR)/'"$$(basename "$$f")"; \
		if [ -f "$$target" ]; then \
			$(SUDO) rm -f "$$target"; \
			echo "removed $$target"; \
		fi; \
	done
