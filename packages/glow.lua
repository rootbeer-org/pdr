return {
    name = "glow",
    description = "Read Markdown in the terminal",
    homepage = "https://github.com/charmbracelet/glow",
    recipe_maintainers = { "tale" },
    default_license = "MIT",
    upstream = {
        github = "charmbracelet/glow",
        repository_id = 219616873,
        tag = "v{version}",
    },
    source = {
        url = "https://codeload.github.com/charmbracelet/glow/tar.gz/refs/tags/{tag}",
        archive = "tar.gz",
        strip_prefix = "glow-{version}",
    },
    build = {
        backend = "go",
        go = {
            binaries = {
                glow = ".",
            },
            variables = {
                ["main.Version"] = "{version}",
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
        bins = { "glow" },
        checks = {
            { "glow", "--version" },
            { "glow", "--help" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            default_version = "3.1.1",
        },
        ["aarch64-macos"] = {
            default_version = "3.1.1",
        },
        ["x86_64-linux"] = {
            default_version = "3.1.1",
        },
    },
    versions = {
        ["3.1.0"] = {
            digests = {
                ["aarch64-linux"] = "84e681f919fdbc0d004d4b8bf04bf9ea270de849763f324220264f97ce98e4d6",
                ["aarch64-macos"] = "84e681f919fdbc0d004d4b8bf04bf9ea270de849763f324220264f97ce98e4d6",
                ["x86_64-linux"] = "84e681f919fdbc0d004d4b8bf04bf9ea270de849763f324220264f97ce98e4d6",
            },
        },
        ["3.1.1"] = {
            digests = {
                ["aarch64-linux"] = "fd911d7b81962914c8ee47d0a861a3b99bd246a4acfec523b4a6169f89d92499",
                ["aarch64-macos"] = "fd911d7b81962914c8ee47d0a861a3b99bd246a4acfec523b4a6169f89d92499",
                ["x86_64-linux"] = "fd911d7b81962914c8ee47d0a861a3b99bd246a4acfec523b4a6169f89d92499",
            },
        },
    },
}
