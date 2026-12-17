# RUN: %fish %s
_tide_parent_dirs

function _uv
    _tide_decolor (_tide_item_uv)
end

set -l tmpdir (mktemp -d)
cd $tmpdir

set -lx tide_uv_icon 󱔎

_uv # CHECK:

touch uv.lock
_uv # CHECK:

printf '3.12.5\n' >.python-version
_uv # CHECK: 󱔎 3.12.5

printf '3.12\n' >.python-version
_uv # CHECK: 󱔎 3.12

printf 'cpython-3.11.9\n' >.python-version
_uv # CHECK: 󱔎 3.11.9

command rm .python-version uv.lock
printf '[project]\nname = "example"\n' >pyproject.toml
_uv # CHECK:

printf '[tool.uv]\n[project]\nrequires-python = ">=3.13"\n' >pyproject.toml
_uv # CHECK: 󱔎 3.13

printf '3.12.5\n' >.python-version
_uv # CHECK: 󱔎 3.12.5
command rm .python-version

printf '[build-system]\nbuild-backend = "uv_build"\n' >pyproject.toml
_uv # CHECK:

touch uv.toml
_uv # CHECK:

printf '[project]\nrequires-python = ">=3.10,<3.14"\n' >pyproject.toml
_uv # CHECK: 󱔎 3.10

command rm -r $tmpdir
