return {
    name = "vim",
    description = "Vi IMproved text editor",
    homepage = "https://www.vim.org",
    recipe_maintainers = { "tale" },
    default_license = "Vim",
    upstream = {
        github = "vim/vim",
        repository_id = 40997482,
        tag = "v{version}",
        -- Vim tags every patch, several a day.
        interval_days = 14,
    },
    source = {
        url = "https://codeload.github.com/vim/vim/tar.gz/refs/tags/{tag}",
        archive = "tar.gz",
        strip_prefix = "vim-{version}",
    },
    build = {
        backend = "custom",
        dependencies = {
            {
                package = "ncurses",
                kind = "link_runtime",
            },
        },
        steps = {
            configure = {
                {
                    "sh",
                    "./configure",
                    "--prefix={prefix}",
                    "--with-features=huge",
                    "--enable-multibyte",
                    "--with-tlib=ncurses",
                    "--enable-gui=no",
                    "--without-x",
                    "--disable-nls",
                    -- Pinned off so no host interpreter links in or loads from the host.
                    "--disable-perlinterp",
                    "--disable-pythoninterp",
                    "--disable-python3interp",
                    "--disable-rubyinterp",
                    "--disable-luainterp",
                    "--disable-tclinterp",
                },
            },
            build = {
                { "make", "-j{jobs}" },
            },
            install = {
                { "make", "install" },
                -- Developer scripts with /usr/bin interpreter lines, which the store scan rejects.
                {
                    "sh",
                    "-c",
                    'rm -rf "$1"/share/vim/vim*/tools',
                    "sh",
                    "{prefix}",
                },
            },
        },
    },
    outputs = {
        bins = { "vim", "ex", "view", "rvim", "rview", "vimdiff", "vimtutor", "xxd" },
        checks = {
            { "vim", "--version" },
            {
                "sh",
                "-c",
                [[set -e
d=$(mktemp -d)
f="$d/x.txt"
printf 'a\n' > "$f"
vim -es -u NONE -i NONE -n -c 'call setline(1, "rootbeer")' -c wq "$f"
grep -qx rootbeer "$f"
rm -rf "$d"
printf '%s\n' ok]],
            },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            default_version = "9.2.1490",
        },
        ["aarch64-macos"] = {
            default_version = "9.2.1490",
        },
        ["x86_64-linux"] = {
            default_version = "9.2.1490",
        },
    },
    versions = {
        ["9.2.1383"] = {
            digests = {
                ["aarch64-linux"] = "a7ade7beee8ef658020b48164f1d963ad84efb26fae114c7312040ede1d7208f",
                ["aarch64-macos"] = "a7ade7beee8ef658020b48164f1d963ad84efb26fae114c7312040ede1d7208f",
                ["x86_64-linux"] = "a7ade7beee8ef658020b48164f1d963ad84efb26fae114c7312040ede1d7208f",
            },
        },
        ["9.2.1490"] = {
            digests = {
                ["aarch64-linux"] = "cf98c062fbc8086b6bc6275ab5a398f3b1ce321223f400c4e8aa168bc273c3b3",
                ["aarch64-macos"] = "cf98c062fbc8086b6bc6275ab5a398f3b1ce321223f400c4e8aa168bc273c3b3",
                ["x86_64-linux"] = "cf98c062fbc8086b6bc6275ab5a398f3b1ce321223f400c4e8aa168bc273c3b3",
            },
        },
    },
}
