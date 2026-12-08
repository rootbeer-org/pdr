return {
    name = "croc",
    description = "Send files between computers securely",
    homepage = "https://github.com/schollz/croc",
    recipe_maintainers = { "tale" },
    default_license = "MIT",
    upstream = {
        github = "schollz/croc",
        repository_id = 107286889,
        tag = "v{version}",
    },
    source = {
        url = "https://codeload.github.com/schollz/croc/tar.gz/refs/tags/{tag}",
        archive = "tar.gz",
        strip_prefix = "croc-{version}",
    },
    build = {
        backend = "go",
        go = {
            binaries = {
                croc = ".",
            },
        },
        dependencies = {
            {
                package = "go",
                kind = "build",
            },
        },
    },
    outputs = {
        bins = { "croc" },
        checks = {
            { "croc", "--version" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            default_version = "11.7.2",
        },
        ["aarch64-macos"] = {
            default_version = "11.7.2",
        },
        ["x86_64-linux"] = {
            default_version = "11.7.2",
        },
    },
    versions = {
        ["11.7.0"] = {
            digests = {
                ["aarch64-linux"] = "e65d4a73f30277a35fcfa18dd76fd6bf20b62e9b3775c42fd7f0c1b1fce75ef3",
                ["aarch64-macos"] = "e65d4a73f30277a35fcfa18dd76fd6bf20b62e9b3775c42fd7f0c1b1fce75ef3",
                ["x86_64-linux"] = "e65d4a73f30277a35fcfa18dd76fd6bf20b62e9b3775c42fd7f0c1b1fce75ef3",
            },
        },
        ["11.7.2"] = {
            digests = {
                ["aarch64-linux"] = "c1da05749622cc3fdf9a16f793c2714fb23ce6faf8eef13607bb69b7770996d6",
                ["aarch64-macos"] = "c1da05749622cc3fdf9a16f793c2714fb23ce6faf8eef13607bb69b7770996d6",
                ["x86_64-linux"] = "c1da05749622cc3fdf9a16f793c2714fb23ce6faf8eef13607bb69b7770996d6",
            },
        },
    },
}
