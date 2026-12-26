# Prologue
MAKEFLAGS += --warn-undefined-variables

# Internal variables
build_cmd := latexmk -pdf -use-make --aux-directory=build
pdfjam_cmd := pdfjam --vanilla
nup_cmd := $(pdfjam_cmd) --noautoscale true --paper a4paper --nup 2x1 --landscape --signature 4 --twoside --shortedge

formats=a5 a6 a7 f26
documents=$(basename $(wildcard *.tex))
languages=de en

# Document names without .tex that are unsuitable for A7 field cards.
a7_exclude = dotted gridded sota-log
a7_documents := $(filter-out $(a7_exclude),$(documents))

# Rules and targets
.PHONY: all $(documents) $(formats) $(languages) \
	$(document)-$(format) $(document)-$(language)
all:

# Register each supported document, format and language under all its targets.
define BUILD_RULE
all $(document) $(format) $(language) \
  $(document)-$(format) $(document)-$(language): $(1)-booklet.pdf

$(1).pdf: $(document).tex inlay.sty Makefile
	$$(build_cmd) -jobname=$(1) -usepretex='\PassOptionsToPackage{$(format), $(language)}{inlay}' $$<

$(1)-booklet.pdf: $(1).pdf build/$(1)-nup.pdf Makefile
	$$(pdfjam_cmd) --rotateoversize true --paper a4paper -o $$@ -- $$< 1-2 build/$(1)-nup.pdf
endef

$(foreach format,$(formats), \
  $(foreach document,$(if $(filter a7,$(format)),$(a7_documents),$(documents)), \
    $(foreach language,$(languages), \
      $(eval $(call BUILD_RULE,$(document)-$(format)-$(language))))))

# Pair A7 cards on A5 before the usual two-up pass to get a 2x2 grid on A4.
# Rotate alternate pairs so the backs line up when flipped on the short edge.
build/%-pairs.pdf: %.pdf Makefile
	$(pdfjam_cmd) --noautoscale true --paper a5paper --nup 1x2 --angle 90 --signature 4 --twoside --otheredge -o $@ -- $< 3-

a7_nup := $(foreach language,$(languages),$(patsubst %,build/%-a7-$(language)-nup.pdf,$(a7_documents)))
$(a7_nup): build/%-nup.pdf: build/%-pairs.pdf Makefile
	$(nup_cmd) -o $@ -- $<

build/%-nup.pdf: %.pdf Makefile
	$(nup_cmd) -o $@ -- $< 3-

.PHONY: clean
clean:
	rm -f *.pdf
	rm -rf build
