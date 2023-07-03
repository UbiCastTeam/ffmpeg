
debian_build:
	docker run --rm -v "${CURDIR}:/opt/src" \
		-e "GITLAB_TOKEN=${GITLAB_TOKEN}" \
		registry.ubicast.net/sys/debian-packaging-helper:bullseye \
		make debian_build_local

debian_build_local:
	/opt/packager/gendeb

debian_upload:
	docker run --rm -v "${CURDIR}:/opt/src" \
		-e "DEB2MM_API_KEY=${DEB2MM_API_KEY}" \
		registry.ubicast.net/sys/debian-packaging-helper:bullseye \
		make debian_upload_local

debian_upload_local:
	/opt/packager/deb2mm --import

debian_shell:
	docker run --rm -it -v "${CURDIR}:/opt/src" \
		registry.ubicast.net/sys/debian-packaging-helper:bullseye \
		/bin/bash
