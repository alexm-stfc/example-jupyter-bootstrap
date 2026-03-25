#!/usr/bin/bash

SCRIPT_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )

echo "(re)creating python virtual env for high5"
rm -rf $SCRIPT_DIR/environ

uv venv $SCRIPT_DIR/environ
VIRTUAL_ENV=$SCRIPT_DIR/environ uv pip install --editable $SCRIPT_DIR/eg-python-package

$SCRIPT_DIR/environ/bin/python -m ipykernel install --user --name=high5

echo "Notebook kernel for high5 is installed."
