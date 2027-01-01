CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara6154
test:
	$(CRYSTAL) spec
demo:
	./bin/ara6154 demo
grafico:
	./bin/ara6154 grafico assets/grafico.svg
serve:
	./bin/ara6154 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara6154 demo
	./bin/ara6154 grafico /tmp/ara6154-grafico.svg
	diff assets/grafico.svg /tmp/ara6154-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara6154-bin
clean:
	rm -f bin/ara6154
