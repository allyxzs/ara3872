CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara3872-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara3872 demo
grafico:
	./bin/ara3872 grafico assets/grafico.svg
serve:
	./bin/ara3872 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara3872 demo
	./bin/ara3872 grafico /tmp/ara3872-grafico.svg
	diff assets/grafico.svg /tmp/ara3872-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara3872-bin
clean:
	rm -f bin/ara3872-bin
