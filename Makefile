# =============================================================================
# Makefile — create-win-project CLI (fully dockerized, no host Node needed)
# Image is CI-aligned with the current tested compatibility profile
# All commands except publish run inside Docker via `docker compose run`
# =============================================================================

IMAGE   := create-win-project:dev
COMPOSE := docker compose

# Host IDs for the container user: so files created through bind mounts are
# owned by you, not root (make clean works without sudo). Falls back to 1000
# where `id` is unavailable (e.g. some Windows shells); compose defaults match.
export UID := $(shell id -u 2>/dev/null || echo 1000)
export GID := $(shell id -g 2>/dev/null || echo 1000)

.DEFAULT_GOAL := help

# ─── Help — grouped by ##@ category ──────────────────────────────────────────
.PHONY: help
help: ## Show all available commands (grouped)
	@awk 'BEGIN {FS=":.*##"} /^##@/ {printf "\n\033[1m%s\033[0m\n", substr($$0,5); next} /^[a-zA-Z0-9_.-]+:.*##/ {printf "  \033[36m%-16s\033[0m %s\n", $$1, $$2}' $(MAKEFILE_LIST)

##@ Container

.PHONY: build
build: ## Build the CI-aligned Docker image
	@docker build -t $(IMAGE) .

.PHONY: rebuild
rebuild: ## Rebuild the Docker image without layer cache
	@$(COMPOSE) build --no-cache app

.PHONY: shell
shell: ## Open a shell inside the container
	@$(COMPOSE) run --rm --entrypoint sh app

.PHONY: clean
clean: ## Remove .demo/ and the Docker image
	@docker rmi $(IMAGE) 2>/dev/null || true
	@rm -rf .demo

##@ Development

.PHONY: generate
generate: ## Run the generator in a disposable container (reuses the image)
	@$(COMPOSE) run --rm app

.PHONY: doctor
doctor: ## Show available host/container development tools
	@$(COMPOSE) run --rm app doctor

.PHONY: demo
demo: ## Run the CLI against .demo/ for testing
	@mkdir -p .demo
	@$(COMPOSE) run --rm -w /app/.demo app

##@ Testing

.PHONY: test
test: ## Run all repository tests
	@$(COMPOSE) run --rm --entrypoint npm app test

.PHONY: audit
audit: ## Audit engine boundaries and stack-owned environment prefixes
	@$(COMPOSE) run --rm --entrypoint sh app -c 'echo "=== Engine stack branching ==="; grep -rn "stack\.frontendKey\|stack\.backendKey" src/engine/ || echo "  None found ✓"; echo ""; echo "=== Stack environment prefixes ==="; grep -rn "NEXT_PUBLIC_\|VITE_\|EXPO_PUBLIC_" src/stacks/ || echo "  None found ✓"'

##@ Release

.PHONY: publish
publish: ## Dispatch npm publish for VERSION (fallback; normally use a GitHub release)
	@test -n "$(VERSION)" || { echo "Usage: make publish VERSION=x.y.z"; exit 1; }
	@command -v gh >/dev/null || { echo "gh CLI is required for manual publish"; exit 1; }
	@gh workflow run publish.yml --ref main -f version=$(VERSION)
