
ecdc: ecdc.sh
	cp ecdc.sh ecdc
	chmod 755 ecdc

install: ecdc
	cp ecdc ${HOME}/bin/ecdc
