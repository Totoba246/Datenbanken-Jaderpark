# make          -> beide PDFs bauen (build/ in teil1 und teil2)
# make abgabe   -> PDFs mit korrektem Abgabe-Dateinamen nach abgabe/ kopieren
# make sqltest  -> SQL gegen lokale PostgreSQL-DB testen
# make clean    -> Buildartefakte löschen

LATEXMK = latexmk -lualatex -interaction=nonstopmode -file-line-error -outdir=build

# Namen werden aus shared/meta.tex gelesen (eine Quelle für alles)
meta = $(shell sed -n 's/.*\\newcommand{\\$(1)}{\([^}]*\)}.*/\1/p' shared/meta.tex | head -1)
KURS   := TINF25D
Z1     := $(call meta,ZuordnungEins)
N1     := $(call meta,NachnameEins)
V1     := $(call meta,VornameEins)
Z2     := $(call meta,ZuordnungZwei)
N2     := $(call meta,NachnameZwei)
V2     := $(call meta,VornameZwei)

.PHONY: all teil1 teil2 abgabe sqltest clean

all: teil1 teil2

teil1:
	cd teil1 && $(LATEXMK) main.tex

teil2:
	cd teil2 && $(LATEXMK) main.tex

abgabe: all
	mkdir -p abgabe
	cp teil1/build/main.pdf "abgabe/$(KURS)_$(Z1)_$(N1)_$(V1)_Kapitel11-bis-17.pdf"
	cp teil2/build/main.pdf "abgabe/$(KURS)_$(Z2)_$(N2)_$(V2)_Kapitel21-bis-27.pdf"
	@ls -1 abgabe

sqltest:
	./sql/test.sh

clean:
	rm -rf teil1/build teil2/build abgabe
