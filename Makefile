LATEXMK := latexmk
LATEX_FLAGS := -pdf -synctex=1 -interaction=nonstopmode -halt-on-error -cd -outdir=../build

VARIANTS := engineering research
SHARED_SOURCE := src/new_truth.tex
BUILD_PDFS := $(addprefix build/,$(addsuffix .pdf,$(VARIANTS)))
OUTPUT_PDFS := $(addprefix output/,$(addsuffix .pdf,$(VARIANTS)))

.PHONY: all engineering research clean

all: $(OUTPUT_PDFS)

engineering: output/engineering.pdf

research: output/research.pdf

$(BUILD_PDFS): build/%.pdf: src/%.tex $(SHARED_SOURCE) | build
	$(LATEXMK) $(LATEX_FLAGS) $<

output/%.pdf: build/%.pdf | output
	cp $< $@

build output:
	mkdir -p $@

clean:
	$(LATEXMK) -C -cd -outdir=../build src/engineering.tex
	$(LATEXMK) -C -cd -outdir=../build src/research.tex
