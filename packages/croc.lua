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
            default_version = "11.6.9",
        },
        ["aarch64-macos"] = {
            default_version = "11.6.9",
        },
        ["x86_64-linux"] = {
            default_version = "11.6.9",
        },
    },
    versions = {
        ["11.6.8"] = {
            digests = {
                ["aarch64-linux"] = "1826c2600536cd73ca8a9b28fdaa15271dc71d9c881a6891b0dd9ed08c586ad2",
                ["aarch64-macos"] = "1826c2600536cd73ca8a9b28fdaa15271dc71d9c881a6891b0dd9ed08c586ad2",
                ["x86_64-linux"] = "1826c2600536cd73ca8a9b28fdaa15271dc71d9c881a6891b0dd9ed08c586ad2",
            },
        },
        ["11.6.9"] = {
            digests = {
                ["aarch64-linux"] = "ddb929d6c95c4ca49b250f6f03c9ff4c95b8adb1e44ae8d9430363f5e4cf5235",
                ["aarch64-macos"] = "ddb929d6c95c4ca49b250f6f03c9ff4c95b8adb1e44ae8d9430363f5e4cf5235",
                ["x86_64-linux"] = "ddb929d6c95c4ca49b250f6f03c9ff4c95b8adb1e44ae8d9430363f5e4cf5235",
            },
        },
    },
}
