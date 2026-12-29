#!/bin/bash
# Run from the repository root after python -m build.
set -eu

published=$(mktemp -d)
trap 'rm -rf "$published"' EXIT

# Collect exactly the files selected for upload, without contacting the index.
curl() {
    local arg
    for arg in "$@"; do
        if [[ $arg == file=@* ]]; then
            cp "${arg#file=@}" "$published/"
            return
        fi
    done
    return 1
}

(
    PYPI_AUTH_KEY=test
    source build-scripts/upload_to_pdj.sh
)

test -f "$published"/*.tar.gz
python -m pip --isolated install --no-index --no-cache-dir --find-links "$published" \
    --only-binary=:all: --no-deps --target "$published/installed" sphinx-pdj-theme
test -f "$published/installed/sphinx_pdj_theme/theme.toml"
