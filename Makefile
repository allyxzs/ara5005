CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara5005-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara5005 demo
grafico:
	./bin/ara5005 grafico assets/grafico.svg
serve:
	./bin/ara5005 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara5005 demo
	./bin/ara5005 grafico /tmp/ara5005-grafico.svg
	diff assets/grafico.svg /tmp/ara5005-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara5005-bin
clean:
	rm -f bin/ara5005-bin
