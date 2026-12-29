#!/bin/bash

set -e
shopt -s failglob
cd dist

project_name=sphinx_pdj_theme

for fname in sphinx[-_]pdj[-_]theme-*.tar.gz "$project_name"-*.whl; do
    curl --fail -F "file=@$fname" -F "prefix=$project_name" \
        https://pypi.poraodojuca.dev/u/ -H "Authorization: Key $PYPI_AUTH_KEY"
done
