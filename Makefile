ROOT := $(abspath $(dir $(lastword $(MAKEFILE_LIST))))

GHOSTTY_SRC := $(ROOT)/config/ghostty/config
GHOSTTY_DEST := $(HOME)/.config/ghostty/config
LOOPER_SRC := $(ROOT)/config/looper/config.toml
LOOPER_DEST := $(HOME)/.looper/config.toml
HERDR_SRC := $(ROOT)/config/herdr/config.toml
HERDR_DEST := $(HOME)/.config/herdr/config.toml
CODEX_AGENTS_SRC := $(ROOT)/config/codex/AGENTS.md
CODEX_AGENTS_DEST := $(HOME)/.codex/AGENTS.md
P10K_SRC := $(ROOT)/config/p10k.zsh
P10K_DEST := $(HOME)/.p10k.zsh
GITCONFIG_SRC := $(ROOT)/config/git/config
GITCONFIG_DEST := $(HOME)/.gitconfig
.PHONY: all ghostty looper herdr codex p10k gitconfig prompt

all: ghostty looper herdr codex p10k gitconfig

ghostty:
	@mkdir -p "$(dir $(GHOSTTY_DEST))"
	@ln -sfn "$(GHOSTTY_SRC)" "$(GHOSTTY_DEST)"
	@echo "linked $(GHOSTTY_DEST) -> $(GHOSTTY_SRC)"

looper:
	@mkdir -p "$(dir $(LOOPER_DEST))"
	@ln -sfn "$(LOOPER_SRC)" "$(LOOPER_DEST)"
	@echo "linked $(LOOPER_DEST) -> $(LOOPER_SRC)"

herdr:
	@mkdir -p "$(dir $(HERDR_DEST))"
	@ln -sfn "$(HERDR_SRC)" "$(HERDR_DEST)"
	@echo "linked $(HERDR_DEST) -> $(HERDR_SRC)"

codex: prompt
	@mkdir -p "$(dir $(CODEX_AGENTS_DEST))"
	@ln -sfn "$(CODEX_AGENTS_SRC)" "$(CODEX_AGENTS_DEST)"
	@echo "linked $(CODEX_AGENTS_DEST) -> $(CODEX_AGENTS_SRC)"

p10k:
	@ln -sfn "$(P10K_SRC)" "$(P10K_DEST)"
	@echo "linked $(P10K_DEST) -> $(P10K_SRC)"

gitconfig:
	@ln -sfn "$(GITCONFIG_SRC)" "$(GITCONFIG_DEST)"
	@echo "linked $(GITCONFIG_DEST) -> $(GITCONFIG_SRC)"

prompt:
	@python3 "$(ROOT)/config/prompt/prompt-generator.py"

.PHONY: karabiner karabiner-enable karabiner-disable
karabiner:
	@python3 "$(ROOT)/config/karabiner/apply.py" prepare

karabiner-enable:
	@python3 "$(ROOT)/config/karabiner/apply.py" enable

karabiner-disable:
	@python3 "$(ROOT)/config/karabiner/apply.py" disable
