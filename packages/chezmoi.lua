return {
    name = "chezmoi",
    description = "Manage dotfiles across machines",
    homepage = "https://www.chezmoi.io/",
    recipe_maintainers = { "tale" },
    default_license = "MIT",
    upstream = {
        github = "twpayne/chezmoi",
        repository_id = 157245200,
        tag = "v{version}",
    },
    source = {
        url = "https://codeload.github.com/twpayne/chezmoi/tar.gz/refs/tags/{tag}",
        archive = "tar.gz",
        strip_prefix = "chezmoi-{version}",
    },
    build = {
        backend = "go",
        go = {
            binaries = {
                chezmoi = ".",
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
        bins = { "chezmoi" },
        checks = {
            { "chezmoi", "--version" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            default_version = "2.75.1",
        },
        ["aarch64-macos"] = {
            default_version = "2.75.1",
        },
        ["x86_64-linux"] = {
            default_version = "2.75.1",
        },
    },
    versions = {
        ["2.75.0"] = {
            digests = {
                ["aarch64-linux"] = "1b38eb49c570f76bc9dee2acacac0bffa054d8adeb7939215bae018b8e918722",
                ["aarch64-macos"] = "1b38eb49c570f76bc9dee2acacac0bffa054d8adeb7939215bae018b8e918722",
                ["x86_64-linux"] = "1b38eb49c570f76bc9dee2acacac0bffa054d8adeb7939215bae018b8e918722",
            },
        },
        ["2.75.1"] = {
            digests = {
                ["aarch64-linux"] = "ec9afd1a8713b1b289ea6acb22e1de09dae561fd8da0e5b2987b492d4b67e7ea",
                ["aarch64-macos"] = "ec9afd1a8713b1b289ea6acb22e1de09dae561fd8da0e5b2987b492d4b67e7ea",
                ["x86_64-linux"] = "ec9afd1a8713b1b289ea6acb22e1de09dae561fd8da0e5b2987b492d4b67e7ea",
            },
        },
    },
}
