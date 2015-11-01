PANDOC=pandoc
DOT=dot
RM=rm -f
FORMAT=markdown+pipe_tables
ARGS= -r ${FORMAT} 
FILTERS=--filter=./pandoc-svg.py

book:
	$(PANDOC) `cat book.index` -o book.pdf ${ARGS} --toc
	$(PANDOC) `cat book.index` -o book.html ${ARGS} --mathjax -s --toc

questions:
	$(PANDOC) `cat questions.index` -o questions.pdf ${ARGS}

activities:
	$(PANDOC) `cat activities.index` -o activities.pdf ${ARGS}

%.pdf: %.md
	$(PANDOC) $< ${FILTERS} ${ARGS} -o $@

%.html: %.md
	$(PANDOC) $< ${FILTERS} ${ARGS} --mathjax -s -o $@

%.svg: %.dot
	$(DOT) -Tsvg $< -o $@

purge:
	$(RM) *.pdf

.PHONY: graph
