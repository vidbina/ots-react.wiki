PANDOC=pandoc
DOT=dot
RM=rm -f
FORMAT=markdown+pipe_tables
ARGS= -r ${FORMAT} 

book:
	$(PANDOC) `cat book.index` -o book.pdf ${ARGS} --toc
	$(PANDOC) `cat book.index` -o book.html ${ARGS} --mathjax -s --toc

questions:
	$(PANDOC) `cat questions.index` -o questions.pdf ${ARGS}

activities:
	$(PANDOC) `cat activities.index` -o activities.pdf ${ARGS}

%.pdf: %.md
	$(PANDOC) $< -o $@ ${ARGS}

%.html: %.md
	$(PANDOC) $< -o $@ ${ARGS} --mathjax -s

%.svg: %.dot
	$(DOT) -Tsvg $< -o $@

purge:
	$(RM) *.pdf

.PHONY: graph
