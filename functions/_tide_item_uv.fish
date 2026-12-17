function _tide_item_uv
    set -l is_uv_project false
    if path is $_tide_parent_dirs/uv.lock $_tide_parent_dirs/uv.toml $_tide_parent_dirs/.uv.toml
        set is_uv_project true
    else
        for pyproject in (path filter $_tide_parent_dirs/pyproject.toml)
            string match -qr '^\s*\[tool\.uv(\.|\])|build-backend\s*=\s*["'\'']uv_build["'\'']' -- <$pyproject &&
                set is_uv_project true && break
        end
    end

    if test $is_uv_project = true; and type -q uv
        uv --version | string match -qr "(?<v>[\d.]+)"
        _tide_print_item uv $tide_uv_icon' ' $v
    end
end
