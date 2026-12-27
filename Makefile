BLOOD ?= blood
COMPILER := $(abspath $(shell command -v $(BLOOD)))
export BLOOD_JOBS ?= 2

.PHONY: check lint test example outside installed

check: lint test example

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
