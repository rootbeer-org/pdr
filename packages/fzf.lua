return {
    name = "fzf",
    description = "Find and select text interactively",
    homepage = "https://junegunn.github.io/fzf/",
    recipe_maintainers = { "tale" },
    default_license = "MIT",
    upstream = {
        github = "junegunn/fzf",
        repository_id = 13807606,
        tag = "v{version}",
    },
    source = {
        url = "https://codeload.github.com/junegunn/fzf/tar.gz/refs/tags/{tag}",
        archive = "tar.gz",
        strip_prefix = "fzf-{version}",
    },
    build = {
        backend = "go",
        go = {
            binaries = {
                fzf = ".",
            },
            variables = {
                ["main.version"] = "{version}",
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
        bins = { "fzf" },
        checks = {
            { "fzf", "--version" },
            { "fzf", "--bash" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            default_version = "0.76.0",
        },
        ["aarch64-macos"] = {
            default_version = "0.76.0",
        },
        ["x86_64-linux"] = {
            default_version = "0.76.0",
        },
    },
    versions = {
        ["0.75.0"] = {
            digests = {
                ["aarch64-linux"] = "165f6e0c1b9ba082346233681e3f1d1374e37f9fd3c1d7b6dfe09659ab893faa",
                ["aarch64-macos"] = "165f6e0c1b9ba082346233681e3f1d1374e37f9fd3c1d7b6dfe09659ab893faa",
                ["x86_64-linux"] = "165f6e0c1b9ba082346233681e3f1d1374e37f9fd3c1d7b6dfe09659ab893faa",
            },
        },
        ["0.76.0"] = {
            digests = {
                ["aarch64-linux"] = "9e2d0314b6c580c56a64c23cafa652a61df43ca6682b8dcdc8f03187f452a811",
                ["aarch64-macos"] = "9e2d0314b6c580c56a64c23cafa652a61df43ca6682b8dcdc8f03187f452a811",
                ["x86_64-linux"] = "9e2d0314b6c580c56a64c23cafa652a61df43ca6682b8dcdc8f03187f452a811",
            },
        },
    },
}
