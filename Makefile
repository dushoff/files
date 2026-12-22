## This is files, a _public_ repo for managing files
## Redoing this 2025 Sep 18 (Thu)
# Make it more of a service directory for ~/Downloads
## Set up good mirrors; stash the Downloads actual Makefile here

pyvenv: ; $(systempyvenv)

current: target
-include target.mk
Ignore = target.mk
## Figure out how to filter this out from wildcard below

-include makestuff/perl.def
-include makestuff/pyvenv.mk
-include makestuff/python.def

Sources = Makefile

vim_session:
	bash -ic "vmt Downloads.mk"

test.md:
	pandoc -o $@ Downloads/*.docx

######################################################################

## lpr.pdf from elsewhere to here
## print.pdf stay in place

## 2026 Jan 04 (Sun) mirroring Downloads from here, and using mirrors from 
## planning as well? Switch to just the former?

## These are service mirrors for Downloads and controlled from there
mirrors += jd picture transit attach

olympia.pdf: stash/pdaRequest.print.pdf stash/olympia.pdf
	pdfjam -o $@ $< 1 $(word 2, $^)

stash/pdaRequest.print.pdf: stash/pdaRequest.pdf

######################################################################

mystery.png: stash/funny.png ; $(rleft)

######################################################################

Ignore += tmp
## mkdir tmp ##

chinConflict.pdf: tmp/chinConflict.print.pdf formDrop/jsig.30.pdf date_1.0.pdf name_1.0.pdf Makefile
	pdfjam $< -o /dev/stdout | \
	cpdf -stamp-on $(word 2, $^) -pos-left "380 200" \
		-stdin -stdout | \
	cpdf -stamp-on $(word 3, $^) -pos-left "380 -555" \
		-stdin -stdout | \
	cpdf -stamp-on $(word 4, $^) -pos-left "380 -540" \
		-stdin -stdout | \
	cat > $@

coates.dushoff.pdf: stash/coates.print.pdf formDrop/jsig.30.pdf Makefile
	pdfjam $< 1 -o /dev/stdout | \
	cpdf -stamp-on $(word 2, $^) -pos-left "350 200" \
		-stdin -stdout | \
	cat > $@

######################################################################

Downloads/all.pdf: $(wildcard Downloads/*.pdf)
	pdfjam -o $@ $^

######################################################################

## sacema.mk

## yt-dlp -o "lecture.mp4" --cookies-from-browser chrome "https://content.echo360.ca/0000.9883f6b4-b34c-4eba-a570-eefe2225808b/31c4acdc-9695-4bb4-96d8-94de56504f95/1/s0_a.m3u8" ##

######################################################################

## This directory has its own cloud, and references the focal cloud as pcloud

pcloud/sevillaFiles.print.1-2.select.pdf: pcloud/sevillaFiles.pdf

sevillaFiles += pcloud/sevillaRequest.print.1-2.select.pdf ##
sevillaFiles += stash/sevillaReg.1.receipt.pdf
sevillaFiles += stash/sevillaFlights.2.receipt.pdf
sevillaFiles += stash/sevillaRoom.3.receipt.pdf

sevilla.pdf: $(sevillaFiles)
	$(pdfcat)

## select doesn't calculate the dependency, so this should not be commented
pcloud/glasgowRequest.print.1-2.select.pdf: pcloud/glasgowRequest.pdf

glasgowFiles = pcloud/glasgowRequest.print.1-2.select.pdf
glasgowFiles += stash/uberGLA.1.receipt.pdf
glasgowFiles += stash/uberKelvin.2.receipt.pdf
glasgowFiles += stash/porGla.3.receipt.pdf
glasgowFiles += stash/bnbGla.4.receipt.pdf
glasgow.pdf: $(glasgowFiles)
	$(pdfcat)

######################################################################

## This breaks Downloads.*go – not order-dependent, deep makinessH
## Downloads/%: | Downloads ;

downlink: | ~/Downloads
	-$(RM) ~/Downloads/Makefile
	cd ~/Downloads && ln -s $(CURDIR)/Downloads.mk Makefile

~/Downloads:
	$(mkdir)

Ignore += Downloads
mirrors += cloud 

######################################################################

## This breaks things like .go ... use a Makefile dependency or what?
## Or don't make things there from here??
## pcloud/%: | pcloud ;
Ignore += pcloud
pcloud: dir=~/screens/org/Planning/cloud
pcloud:
	$(linkdirname)

## stash/%: | stash ;
Ignore += stash
stash: dir=~/screens/org/Planning/stash
stash:
	$(linkdirname)

######################################################################

Ignore += *.pdf *.png *.jpg

######################################################################

## Current

oglaza.lpr.pdf: Downloads/oglaza.pdf

hiring.lpr.pdf: Downloads/hiring.pdf

oviyaConflict.lpr.pdf: Downloads/oviyaConflict.pdf
oviyaSig.pdf: oviyaConflict.lpr.pdf formDrop/jsig.25.pdf date_1.0.pdf name_1.0.pdf
	pdfjam $< -o /dev/stdout | \
	cpdf -stamp-on $(word 2, $^) -pos-left "380 200" \
		-stdin -stdout | \
	cpdf -stamp-on $(word 3, $^) -pos-left "380 -555" \
		-stdin -stdout | \
	cpdf -stamp-on $(word 4, $^) -pos-left "380 -540" \
		-stdin -stdout | \
	cat > $@

######################################################################

## Compile reimbursement requests

pdaRequest.pdf: pdaRequest.lpr.pdf
	pdfjam -o $@ $< 1
Downloads/pdaRequest.pdf: pdaRequest.print.pdf stash/pdaNarrative.pdf stash/entertainment.pdf stash/phoenixForm.pdf
	$(pdfcat)

## Downloads/memEligible.print.pdf:

######################################################################

## Messing with pptx

pptxq.py: | python-pptx.pip

Ignore += *.qmd.log

## Downloads/effects.qmd: Downloads/effects.pptx
Downloads/%.qmd: %.qmd.log ;
Downloads/%.qmd: %.qmd.log ;
%.qmd.log: Downloads/%.pptx pptxq.py
	$(PITH)

Ignore += img/ *.html
## pptx2md Downloads/survey.pptx ##
## mv out.md new.md ##
## del out.md ##

######################################################################

## Too tall to be a FB profile
turkey.jpg: pcloud/turkey.jpg
	convert -crop 960x720+500+080 $< $@

######################################################################

Sources += signing.md

## Flatten with gs, not lpr: cups drops fields that evince saves without an appearance stream
zhou.gs.pdf: Downloads/incompleteZhou.pdf
	gs -q -dBATCH -dNOPAUSE -sDEVICE=pdfwrite -o $@ $<
Downloads/zhou.signed.pdf: zhou.gs.pdf formDrop/jsig.30.pdf Makefile
	pdfjam $< -o /dev/stdout | \
	cpdf -stamp-on $(word 2, $^) -pos-left "170 275" \
		-stdin -stdout | \
	cat > $@

## Downloads/Stell2628.pdf: signing.md
Downloads/Stell2628.pdf: cloud/Stell2628-0.pdf Downloads/Stell2628.page.pdf
	$(pdfdog)
Downloads/Stell2628.page.pdf: cloud/Stell2628.pdf formDrop/jsig.30.pdf date_1.2.pdf
	pdfjam $< 2 -o /dev/stdout | \
	cpdf -stamp-on $(word 2, $^) -pos-left "100  300" \
		-stdin -stdout | \
	cpdf -stamp-on $(word 3, $^) -pos-left "300 -620" \
		-stdin -stdout | \
	cat > $@

## Signing
Downloads/SFUF300.pdf: cloud/SFUF300.pdf formDrop/jsig.30.pdf date_1.2.pdf
	pdfjam $< 1 -o /dev/stdout | \
	cpdf -stamp-on $(word 2, $^) -pos-left "50  160" \
		-stdin -stdout | \
	cpdf -stamp-on $(word 3, $^) -pos-left "10 -820" \
		-stdin -stdout | \
	cat > $@

rwandaTransfer.pdf: stash/rwandaTransfer.print.pdf formDrop/jsig.30.pdf Makefile
	pdfjam $< 2 -o /dev/stdout | \
	cpdf -stamp-on $(word 2, $^) -pos-left "360 252" \
		-stdin -stdout | \
	cat > $@

Downloads/rwandaTransfer.pdf: stash/rwandaTransfer.print.pdf rwandaTransfer.pdf
	pdfjam $< 1 $(word 2, $^) 1 $< 3 -o $@

jezreelTransfer.sig.pdf: stash/jezreelTransfer.print.pdf formDrop/jsig.30.pdf Makefile
	pdfjam $< 2 -o /dev/stdout | \
	cpdf -stamp-on $(word 2, $^) -pos-left "270 190" \
		-stdin -stdout | \
	cat > $@

jezreelTransfer.pages.pdf: stash/jezreelTransfer.print.pdf jezreelTransfer.sig.pdf Makefile
	pdfjam -o $@ $< 1 $(word 2, $^)

pcloud/durrantReferral.pdf: cloud/durrantReferral.pdf formDrop/jsig.30.pdf
	pdfjam $< -o /dev/stdout | \
	cpdf -stamp-on $(word 2, $^) -pos-left "80 360" \
		-stdin -stdout | \
	cat > $@

Downloads/dongXuanFinal.sig.pdf: pcloud/dongXuan.pdf formDrop/jsig.30.pdf
	pdfjam $< 4 -o /dev/stdout | \
	cpdf -stamp-on $(word 2, $^) -pos-left "110 245" \
		-stdin -stdout | \
	cat > $@

Downloads/hkuEFT.pdf: pcloud/hkuEFT.print.pdf formDrop/jsig.30.pdf Makefile
	pdfjam $< -o /dev/stdout | \
	cpdf -stamp-on $(word 2, $^) -pos-left "117 167" \
		-stdin -stdout | \
	cat > $@

Downloads/mckeeFirst.signed.pdf: Downloads/mckeeFirst.print.pdf formDrop/jsig.30.pdf Makefile
	pdfjam $< -o /dev/stdout | \
	cpdf -stamp-on $(word 2, $^) -pos-left "400 257" \
		-stdin -stdout | \
	cat > $@

Downloads/HutchLabGrade.pdf: cloud/HutchLabGrade.print.pdf formDrop/jsig.30.pdf
	pdfjam $< -o /dev/stdout | \
	cpdf -stamp-on $(word 2, $^) -pos-left "150 275" \
		-stdin -stdout | \
	cat > $@

######################################################################

## Playing

Sources += size.txt
size.pdf: size.txt Makefile
	pdfroff $< > $@

Sources += address.txt

address.txt.pdf: address.txt Makefile

######################################################################

## am.right.jpg: am.jpg

rleft = convert -rotate 270 $< $@
rright = convert -rotate 90 $< $@ 
rup = convert -rotate 180 $< $@ 

stash/trieste.right.pdf: stash/trieste.pdf
	$(rright)
stash/triesteKey.right.pdf: stash/triesteKey.pdf
	$(rright)

stash/prop1.jpg: Downloads/prop1.jpg
	$(rup)

Downloads/babyFam.right.jpg: stash/babyFam.jpg
	$(rright)

%.left.jpg: %.jpg
	$(rleft)

%.right.jpg: %.jpg
	convert -rotate 90 $< $@ 

mmedFlyer.jpg: stash/mmedFlyer.pdf Makefile

mmedFlyer.png: stash/mmedFlyer.pdf Makefile
	convert -density 400 -trim -quality 95 -sharpen 0x1.0 $< $@
	## convert $< $@

######################################################################

## alpine etc.

Sources += $(wildcard *.R)

## contacts.Rout.tsv: contacts.R Downloads/contacts.csv
contacts.Rout: contacts.R Downloads/contacts.csv
	$(pipeR)

Ignore += contacts.txt
contacts.txt: contacts.Rout.tsv contacts.pl
	$(PUSH)

######################################################################

brinForm.signed.pdf: pcloud/brinForm.pdf.pdf formDrop/jsig.30.pdf
	pdfjam $< 1 -o /dev/stdout | \
	cpdf -stamp-on $(word 2, $^) -pos-left "155 110" \
		-stdin -stdout | \
	cat > $@

brinReimburse.pdf: brinForm.signed.pdf pcloud/unitedBrin.pdf 
	$(pdfdog)

Downloads/spc.pdf: Downloads/proposal.pdf Downloads/previewBudgetModule.pdf
	$(pdfdog)

######################################################################

Ignore += name.txt

## cloud/key.pdf
key.sig.pdf: cloud/key.print.pdf formDrop/jsig.30.pdf 26313.echo.txt.pdf
	pdfjam $< 1 -o /dev/stdout | \
	cpdf -stamp-on $(word 2, $^) -pos-left "148 118" \
		-stdin -stdout | \
	cpdf -stamp-on $(word 3, $^) -pos-left "405 -648" \
		-stdin -stdout | \
	pdfjam -o $@ /dev/stdin 1 $< 2

## cloud/hutchCurrent.pdf (gD here)
hutchCurrent.pdf: cloud/hutchCurrent.print.pdf formDrop/jsig.30.pdf Makefile
	pdfjam $< 1 -o /dev/stdout | \
	cpdf -stamp-on $(word 2, $^) -pos-left "365 262" \
		-stdin -stdout | \
	cat > $@

W9.signed.pdf: cloud/W9.print.pdf formDrop/jsig.30.pdf date_1.2.pdf
	pdfjam $< 1 -o /dev/stdout | \
	cpdf -stamp-on $(word 2, $^) -pos-left "155 255" \
		-stdin -stdout | \
	cpdf -stamp-on $(word 3, $^) -pos-left "315 -670" \
		-stdin -stdout | \
	cat > $@

UMD_wire.pdf: cloud/UMD_wire.print.pdf formDrop/jsig.30.pdf date_1.2.pdf name_1.2.pdf
	pdfjam $< 1 -o /dev/stdout | \
	cpdf -stamp-on $(word 2, $^) -pos-left "310  105" \
		-stdin -stdout | \
	cpdf -stamp-on $(word 3, $^) -pos-left "335 -820" \
		-stdin -stdout | \
	cpdf -stamp-on $(word 4, $^) -pos-left "115 -820" \
		-stdin -stdout | \
	cat > $@

## Todd Parsons' version of the phenHet formula
Ignore += *.out
Ignore += GammaPowerLaw.bib
GammaPowerLaw.pdf: cloud/GammaPowerLaw.tex
	$(RUNLatex)

UMD_sub.pdf: W9.signed.pdf UMD_wire.pdf
	$(pdfdog)

Stelmach_form.signed.pdf: Stelmach_form.print.pdf formDrop/jsig.30.pdf
	pdfjam $< 2 -o /dev/stdout | \
	cpdf -stamp-on $(word 2, $^) -pos-left "420 330" \
		-stdin -stdout | \
	pdfjam $< 1 /dev/stdin 1 $< 3-4 -o /dev/stdout | \
	cat > $@

## This is the old Dropbox Downloads Makefile I guess
Sources += content.mk

## This is probably also the right place for the Makefile that lives in ~/Downloads; accumulate stuff first and them make some sort of link rule
Sources += Downloads.mk Downloads.md

Sources += $(filter-out target.mk, $(wildcard *.mk))

prompt:

-include dongxuan.mk

Downloads/Makefile: fake
	cd $(dir $@) && ln -fs $(CURDIR)/Downloads.mk $(notdir $@)
fake: ;

######################################################################

Sources += $(wildcard *.sh)
Ignore += *.X
%.X: %
	chmod a+x $<
	touch $@

nonoose.png: Downloads/noose.webp NO.sh.X
	./NO.sh $< $@
	file $@

######################################################################

## Printing
## If we want to take stuff directly from pcloud (or maybe stash?)
## To use a local file, use .print instead (from forms.mk)
%.lpr.pdf: pcloud/%.pdf | ~/PDF
	$(cups_print)

%.lpr.pdf: Downloads/%.pdf | ~/PDF
	$(cups_print)

%.lpr.pdf: stash/%.pdf | ~/PDF
	$(cups_print)

%.lpr.pdf: cloud/%.pdf | ~/PDF
	$(cups_print)

######################################################################

## Why do things here vs Downloads? Try to get your head straight

## rd.unlocked.pdf: rd.pdf
%.unlocked.pdf: %.pdf
	gs \
	-dNOPAUSE -dBATCH -dSAFER \
	-sDEVICE=pdfwrite \
	-dPDFSETTINGS=/printer \
	-dCompatibilityLevel=1.4 \
	-o $@ \
	-dFILTERVECTOR \
	-dFILTERTEXT \
	$<

## rd.cleaned.pdf: rd.pdf
%.cleaned.pdf: %.pdf
	gs -sDEVICE=pdfwrite -o $@ -dPDFSETTINGS=/prepress $<

## rd.unlocked.pdf.png:
%.pdf.png: %.pdf
	pdftoppm $< page -png

######################################################################

### Makestuff

Ignore += makestuff
msrepo = https://github.com/dushoff

Makefile: makestuff/05.stamp
makestuff/%.stamp:
	- $(RM) makestuff/*.stamp
	(cd makestuff && $(MAKE) pull) || git clone --depth 1 $(msrepo)/makestuff
	touch $@

-include makestuff/os.mk

-include makestuff/forms.mk
-include makestuff/receipts.mk
-include makestuff/mirror.mk
-include makestuff/texj.mk
-include makestuff/pipeR.mk

-include makestuff/git.mk
-include makestuff/visual.mk
