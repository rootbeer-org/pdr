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
            default_version = "11.7.0",
        },
        ["aarch64-macos"] = {
            default_version = "11.7.0",
        },
        ["x86_64-linux"] = {
            default_version = "11.7.0",
        },
    },
    versions = {
        ["11.6.9"] = {
            digests = {
                ["aarch64-linux"] = "ddb929d6c95c4ca49b250f6f03c9ff4c95b8adb1e44ae8d9430363f5e4cf5235",
                ["aarch64-macos"] = "ddb929d6c95c4ca49b250f6f03c9ff4c95b8adb1e44ae8d9430363f5e4cf5235",
                ["x86_64-linux"] = "ddb929d6c95c4ca49b250f6f03c9ff4c95b8adb1e44ae8d9430363f5e4cf5235",
            },
        },
        ["11.7.0"] = {
            digests = {
                ["aarch64-linux"] = "e65d4a73f30277a35fcfa18dd76fd6bf20b62e9b3775c42fd7f0c1b1fce75ef3",
                ["aarch64-macos"] = "e65d4a73f30277a35fcfa18dd76fd6bf20b62e9b3775c42fd7f0c1b1fce75ef3",
                ["x86_64-linux"] = "e65d4a73f30277a35fcfa18dd76fd6bf20b62e9b3775c42fd7f0c1b1fce75ef3",
            },
        },
    },
}
