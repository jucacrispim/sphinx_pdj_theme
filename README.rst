PdJ Sphinx Theme
================

This theme is a dark theme for sphinx documentation based on the
read the docs theme.

To install it, use pip:


.. code-block:: sh

  $ python -m pip install sphinx-pdj-theme --extra-index-url=https://pypi.poraodojuca.dev

If pip reports ``metadata has 'unknown'`` or falls back to 0.2.1 when building
from source, an older setuptools may be unable to read ``pyproject.toml``.
On Ubuntu 22.04, try a fresh virtual environment with updated build tools.

.. code-block:: sh

  $ python3 -m venv .venv
  $ . .venv/bin/activate
  $ python -m pip install --upgrade pip 'setuptools>=65' 'wheel>=0.38'
  $ python -m pip install sphinx-pdj-theme --extra-index-url=https://pypi.poraodojuca.dev

To enable it in your project documentation, set the following in
your conf.py file.

.. code-block:: python

   import sphinx_pdj_theme
   html_theme = 'sphinx_pdj_theme'
   htm_theme_path = [sphinx_pdj_theme.get_html_theme_path()]
