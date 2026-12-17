# RUN: %fish %s
_tide_parent_dirs

function _uv
    _tide_decolor (_tide_item_uv)
end

set -l tmpdir (mktemp -d)
cd $tmpdir

mock uv --version "echo 'uv 0.13.13 (aarch64-apple-darwin)'"
set -lx tide_uv_icon 󱔎

_uv # CHECK:

touch uv.lock
_uv # CHECK: 󱔎 0.13.13

command rm uv.lock
printf '[project]\nname = "example"\n' >pyproject.toml
_uv # CHECK:

printf '[tool.uv]\n' >pyproject.toml
_uv # CHECK: 󱔎 0.13.13

printf '[build-system]\nbuild-backend = "uv_build"\n' >pyproject.toml
_uv # CHECK: 󱔎 0.13.13

command rm pyproject.toml
touch uv.toml
_uv # CHECK: 󱔎 0.13.13

command rm -r $tmpdir
