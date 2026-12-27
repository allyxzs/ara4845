CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4845-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4845 demo
grafico:
	./bin/ara4845 grafico assets/grafico.svg
serve:
	./bin/ara4845 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4845 demo
	./bin/ara4845 grafico /tmp/ara4845-grafico.svg
	diff assets/grafico.svg /tmp/ara4845-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4845-bin
clean:
	rm -f bin/ara4845-bin
