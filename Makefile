CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara6023-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara6023 demo
grafico:
	./bin/ara6023 grafico assets/grafico.svg
serve:
	./bin/ara6023 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara6023 demo
	./bin/ara6023 grafico /tmp/ara6023-grafico.svg
	diff assets/grafico.svg /tmp/ara6023-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara6023-bin
clean:
	rm -f bin/ara6023-bin
