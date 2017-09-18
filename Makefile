SOURCES = Home.md Installation-instructions.md References-and-additional-resources.md \
		The-xraylib-API-list-of-all-functions.md Using-the-xraylib-API-and-command-line-interface.md \
		Code-examples.md Appendix-xraylib-macros.md

OBJECTS = Home.tex Installation-instructions.tex References-and-additional-resources.tex \
		The-xraylib-API-list-of-all-functions.tex Using-the-xraylib-API-and-command-line-interface.tex \
		Code-examples.tex Appendix-xraylib-macros.tex


xraylib-manual.pdf: $(SOURCES) $(OBJECTS) xraylib-manual.tex
	@echo "Building documentation"	
	xelatex xraylib-manual.tex
	xelatex xraylib-manual.tex
	xelatex xraylib-manual.tex
	
#xraylib-manual.pdf: all




.md.tex:
	gsed -e 's/\* \*\*\(.\{1,\}\)\*\*.\{0,\}//' \
	    -e 's/## Table of contents//' \
	    -e 's/\.\.\/wiki\/figures/figures/' \
	    -e 's/^\(#\{2,3\}\) <a id="\(.\{1,\}\)"><\/a>\(.\{1,\}\)/\1 \3\nLABEL\2/' \
	    -e 's/<sub>/BEGINSUB/g' \
	    -e 's/<\/sub>/ENDSUB/g' \
            -e 's/<sup>/BEGINSUP/g' \
            -e 's/<\/sup>/ENDSUP/g' \
	    -e 's/](\.\.\/wiki\/\(.\{1,\}\)#/](#/g' \
	    -e 's/](\.\.\/wiki\/\(.\{1,\}\))/](#\1)/g' \
	    $< > $<.bkp
	pandoc --metadata link-citations --wrap=none -f markdown_github -t latex -o $@.bkp $<.bkp
	gsed -e 's/\\includegraphics\(.\{1,\}\)/\\begin{center}\\includegraphics[width=1.0\\textwidth]\1\\end{center}/' \
	    -e 's/LABEL\(.\{1,\}\)/\\label{\1}/' \
            -e 's/BEGINSUB/$$_{/g' \
            -e 's/ENDSUB/}$$/g' \
            -e 's/BEGINSUP/$$^{/g' \
            -e 's/ENDSUP/}$$/g' \
	    -e '/^\\label/s/\\_/_/g' \
	    $@.bkp > $@
	rm -f $<.bkp $@.bkp

scp: xraylib-manual.pdf
	scp -P 6522 xraylib-manual.pdf schoon@lvserver.ugent.be:/var/www/html/xraylib/

.SUFFIXES: .md .tex


clean:
	rm -f $(OBJECTS) *.bkp
	rm -f *.aux
	rm -f *.log
	rm -f *.toc
	rm -f *.bbl
	rm -f *.blg
	rm -f *.bak
	rm -f .*.swp
	rm -f *.idx
	rm -f *.ilg
	rm -f *.ind
	rm -f *.out
