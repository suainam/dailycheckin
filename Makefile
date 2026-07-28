UV ?= uv
UV_CACHE_DIR ?= /tmp/dailycheckin-uv-cache

.PHONY: clean sdist upload pre-commit mkdocs repo-check

sdist: clean
	python3 setup.py sdist bdist_wheel --universa

upload: clean
	python3 setup.py upload

clean:
	rm -rf build dailycheckin.egg-info dist

pre-commit:
	pre-commit run --all-files

repo-check:
	UV_CACHE_DIR="$(UV_CACHE_DIR)" $(UV) run --frozen --no-sync python -m compileall -q dailycheckin scripts
	UV_CACHE_DIR="$(UV_CACHE_DIR)" $(UV) run --frozen --no-sync python -m unittest discover -s tests -v
	git diff --check
