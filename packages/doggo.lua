return {
    name = "doggo",
    description = "Look up DNS records from the terminal",
    homepage = "https://doggo.mrkaran.dev/",
    recipe_maintainers = { "tale" },
    default_license = "GPL-3.0-only",
    upstream = {
        github = "mr-karan/doggo",
        repository_id = 319848237,
        tag = "v{version}",
    },
    source = {
        url = "https://codeload.github.com/mr-karan/doggo/tar.gz/refs/tags/{tag}",
        archive = "tar.gz",
        strip_prefix = "doggo-{version}",
    },
    build = {
        backend = "go",
        go = {
            binaries = {
                doggo = "./cmd/doggo",
            },
            variables = {
                ["main.buildVersion"] = "v{version}",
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
        bins = { "doggo" },
        checks = {
            { "doggo", "--version" },
            { "doggo", "--help" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            default_version = "1.5.1",
        },
        ["aarch64-macos"] = {
            default_version = "1.5.1",
        },
        ["x86_64-linux"] = {
            default_version = "1.5.1",
        },
    },
    versions = {
        ["1.5.0"] = {
            digests = {
                ["aarch64-linux"] = "b69036fa3d0d44e5097e60bb866710b6c0dbd3b8864c61915a8ce16d17aa2ba4",
                ["aarch64-macos"] = "b69036fa3d0d44e5097e60bb866710b6c0dbd3b8864c61915a8ce16d17aa2ba4",
                ["x86_64-linux"] = "b69036fa3d0d44e5097e60bb866710b6c0dbd3b8864c61915a8ce16d17aa2ba4",
            },
        },
        ["1.5.1"] = {
            digests = {
                ["aarch64-linux"] = "45c4661e87e6283b3861a716c7e9aca7352b8a49f5c077ce2a8f0ab983b4ccc3",
                ["aarch64-macos"] = "45c4661e87e6283b3861a716c7e9aca7352b8a49f5c077ce2a8f0ab983b4ccc3",
                ["x86_64-linux"] = "45c4661e87e6283b3861a716c7e9aca7352b8a49f5c077ce2a8f0ab983b4ccc3",
            },
        },
    },
}
