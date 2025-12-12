alias fmt := format
alias t := test
alias c := check

#---------------#
# Installing packages #
#---------------#

# sync packages with pyproject.toml
setup:
  uv sync --all-packages


#---------------#
# running tests #
#---------------#

# run tests
test:
  @uv run pytest
  @echo "Tests passed"


#-----------------------#
# code quality and misc #
#-----------------------#

# Check the code cleanliness
check:
  @uv run ruff check
  @uv run ruff format --check
  @uv run pyright-python


# Format the code
format:
  uv run ruff format