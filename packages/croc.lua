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
            default_version = "11.7.4",
        },
        ["aarch64-macos"] = {
            default_version = "11.7.4",
        },
        ["x86_64-linux"] = {
            default_version = "11.7.4",
        },
    },
    versions = {
        ["11.7.3"] = {
            digests = {
                ["aarch64-linux"] = "6c7d4e526bc85d6cccb767c98fe130889dfd43567ee74add4d742da3885e3571",
                ["aarch64-macos"] = "6c7d4e526bc85d6cccb767c98fe130889dfd43567ee74add4d742da3885e3571",
                ["x86_64-linux"] = "6c7d4e526bc85d6cccb767c98fe130889dfd43567ee74add4d742da3885e3571",
            },
        },
        ["11.7.4"] = {
            digests = {
                ["aarch64-linux"] = "e27a943811ced886d652a52682f41816cc02d13a2b6c9fe7eb94fdb2f9f1e440",
                ["aarch64-macos"] = "e27a943811ced886d652a52682f41816cc02d13a2b6c9fe7eb94fdb2f9f1e440",
                ["x86_64-linux"] = "e27a943811ced886d652a52682f41816cc02d13a2b6c9fe7eb94fdb2f9f1e440",
            },
        },
    },
}
