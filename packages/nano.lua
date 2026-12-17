return {
    name = "nano",
    description = "Simple text editor for the terminal",
    homepage = "https://www.nano-editor.org",
    recipe_maintainers = { "tale" },
    default_license = "GPL-3.0-or-later",
    upstream = {
        git = "https://https.git.savannah.gnu.org/git/nano.git",
        tag = "v{version}",
    },
    source = {
        url = "https://www.nano-editor.org/dist/v{major}/nano-{version}.tar.xz",
        archive = "tar.xz",
        strip_prefix = "nano-{version}",
    },
    build = {
        backend = "custom",
        dependencies = {
            {
                package = "pkgconf",
                kind = "build",
            },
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
                    "--sysconfdir=/etc",
                    "--enable-utf8",
                    "--disable-nls",
                    -- Pinned off so a host libmagic never links in; file types still come from
                    -- syntax file names and headers.
                    "--disable-libmagic",
                },
            },
            build = {
                { "make", "-j{jobs}" },
            },
            check = {
                { "make", "check" },
                { "src/nano", "--version" },
            },
            install = {
                { "make", "install" },
            },
        },
    },
    -- nano edits only inside a terminal, so checks stop at its command line.
    outputs = {
        bins = { "nano", "rnano" },
        checks = {
            { "nano", "--version" },
            { "nano", "--help" },
            { "rnano", "--version" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            default_version = "9.4",
        },
        ["aarch64-macos"] = {
            default_version = "9.4",
        },
        ["x86_64-linux"] = {
            default_version = "9.4",
        },
    },
    versions = {
        ["9.3"] = {
            digests = {
                ["aarch64-linux"] = "a9affc52c9596ee0682bcdd4ceb3c0b235eb221d83d733dfd9b0dff45897cb0d",
                ["aarch64-macos"] = "a9affc52c9596ee0682bcdd4ceb3c0b235eb221d83d733dfd9b0dff45897cb0d",
                ["x86_64-linux"] = "a9affc52c9596ee0682bcdd4ceb3c0b235eb221d83d733dfd9b0dff45897cb0d",
            },
        },
        ["9.4"] = {
            digests = {
                ["aarch64-linux"] = "f3b688f50d7458cd6cfcea1200a8dad7405fe92da7036200eb7ecf42480c99be",
                ["aarch64-macos"] = "f3b688f50d7458cd6cfcea1200a8dad7405fe92da7036200eb7ecf42480c99be",
                ["x86_64-linux"] = "f3b688f50d7458cd6cfcea1200a8dad7405fe92da7036200eb7ecf42480c99be",
            },
        },
    },
}
