return {
    name = "lazygit",
    description = "Manage Git repositories in a terminal interface",
    homepage = "https://github.com/jesseduffield/lazygit",
    recipe_maintainers = { "tale" },
    default_license = "MIT",
    upstream = {
        github = "jesseduffield/lazygit",
        repository_id = 134017286,
        tag = "v{version}",
    },
    source = {
        url = "https://codeload.github.com/jesseduffield/lazygit/tar.gz/refs/tags/{tag}",
        archive = "tar.gz",
        strip_prefix = "lazygit-{version}",
    },
    build = {
        backend = "go",
        go = {
            binaries = {
                lazygit = ".",
            },
            variables = {
                ["main.buildSource"] = "Rootbeer",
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
        bins = { "lazygit" },
        checks = {
            { "lazygit", "--version" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            default_version = "0.69.0",
        },
        ["aarch64-macos"] = {
            default_version = "0.69.0",
        },
        ["x86_64-linux"] = {
            default_version = "0.69.0",
        },
    },
    versions = {
        ["0.68.0"] = {
            digests = {
                ["aarch64-linux"] = "aca5ce2875c11c9933b50c3858299893848cbdb140100d26481303a6cda8822f",
                ["aarch64-macos"] = "aca5ce2875c11c9933b50c3858299893848cbdb140100d26481303a6cda8822f",
                ["x86_64-linux"] = "aca5ce2875c11c9933b50c3858299893848cbdb140100d26481303a6cda8822f",
            },
        },
        ["0.69.0"] = {
            digests = {
                ["aarch64-linux"] = "d937c3029bdfd26f2d9612ea978c29d035393f7b43298bdbdf136b92f4ab24c0",
                ["aarch64-macos"] = "d937c3029bdfd26f2d9612ea978c29d035393f7b43298bdbdf136b92f4ab24c0",
                ["x86_64-linux"] = "d937c3029bdfd26f2d9612ea978c29d035393f7b43298bdbdf136b92f4ab24c0",
            },
        },
    },
}
