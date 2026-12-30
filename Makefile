BLOOD ?= blood
COMPILER := $(abspath $(shell command -v $(BLOOD)))
export BLOOD_JOBS ?= 2

.PHONY: check lint test example outside installed

check: export BLOOD_NO_VERDICT_CACHE := 1
check: lint test example

.PHONY: test-cached
test-cached: export BLOOD_DB = $(TEST_DB)
test-cached:
	@case "$$BLOOD_DB" in /*) ;; *) echo "set TEST_DB to an absolute path for this checkout" >&2; exit 2;; esac
	$(MAKE) test

lint:
	$(BLOOD) check .
	$(BLOOD) lint .
	cd example && $(COMPILER) check .

test:
	$(BLOOD) test . --timeout 120

example:
	mkdir -p .build
	cd example && $(COMPILER) build example.main --dev -o ../.build/example
	.build/example > .build/actual.txt
	diff -u example/expected.txt .build/actual.txt
	cat .build/actual.txt

outside installed:
	./scripts/consumer.sh "$@" "$(BLOOD)"

# Exercise the selected compiler even when the workspace pins a different version.
.PHONY: compat
compat: export BLOOD_TOOLCHAIN := local
compat: export BLOOD_NO_VERDICT_CACHE := 1
compat:
	$(BLOOD) --version
	$(MAKE) -j1 check
