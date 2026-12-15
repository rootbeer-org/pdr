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
            default_version = "11.7.3",
        },
        ["aarch64-macos"] = {
            default_version = "11.7.3",
        },
        ["x86_64-linux"] = {
            default_version = "11.7.3",
        },
    },
    versions = {
        ["11.7.2"] = {
            digests = {
                ["aarch64-linux"] = "c1da05749622cc3fdf9a16f793c2714fb23ce6faf8eef13607bb69b7770996d6",
                ["aarch64-macos"] = "c1da05749622cc3fdf9a16f793c2714fb23ce6faf8eef13607bb69b7770996d6",
                ["x86_64-linux"] = "c1da05749622cc3fdf9a16f793c2714fb23ce6faf8eef13607bb69b7770996d6",
            },
        },
        ["11.7.3"] = {
            digests = {
                ["aarch64-linux"] = "6c7d4e526bc85d6cccb767c98fe130889dfd43567ee74add4d742da3885e3571",
                ["aarch64-macos"] = "6c7d4e526bc85d6cccb767c98fe130889dfd43567ee74add4d742da3885e3571",
                ["x86_64-linux"] = "6c7d4e526bc85d6cccb767c98fe130889dfd43567ee74add4d742da3885e3571",
            },
        },
    },
}
