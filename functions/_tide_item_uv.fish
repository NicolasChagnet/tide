function _tide_item_uv
    set -l pyprojects (path filter $_tide_parent_dirs/pyproject.toml)
    set -l is_uv_project false
    if path is $_tide_parent_dirs/uv.lock $_tide_parent_dirs/uv.toml $_tide_parent_dirs/.uv.toml
        set is_uv_project true
    else
        for pyproject in $pyprojects
            string match -qr '^\s*\[tool\.uv(\.|\])|build-backend\s*=\s*["'\'']uv_build["'\'']' <$pyproject &&
                set is_uv_project true && break
        end
    end
    test $is_uv_project = true || return

    set -l python_version
    for file in (path filter $_tide_parent_dirs/.python-version)
        read -l line <$file
        if string match -qr '(?<v>\d+(\.\d+)*)' -- $line
            set python_version $v
        else
            set python_version
        end
    end
    if test -z "$python_version"; and test (count $pyprojects) -gt 0
        string match -qr '^\s*requires-python\s*=\s*"[^\d]*(?<v>\d+(\.\d+)*)' <$pyprojects[-1] &&
            set python_version $v
    end
    test -n "$python_version" || return

    _tide_print_item uv $tide_uv_icon' ' $python_version
end
