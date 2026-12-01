.PHONY: doctor compile upload ports

doctor:
	./scripts/doctor.sh

compile:
	./scripts/compile.sh

upload:
	./scripts/upload.sh "$(PORT)"

ports:
	./scripts/list-ports.sh
