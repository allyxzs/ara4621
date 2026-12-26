CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4621-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4621 demo
grafico:
	./bin/ara4621 grafico assets/grafico.svg
serve:
	./bin/ara4621 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4621 demo
	./bin/ara4621 grafico /tmp/ara4621-grafico.svg
	diff assets/grafico.svg /tmp/ara4621-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4621-bin
clean:
	rm -f bin/ara4621-bin
