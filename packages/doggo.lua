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
            default_version = "1.5.0",
        },
        ["aarch64-macos"] = {
            default_version = "1.5.0",
        },
        ["x86_64-linux"] = {
            default_version = "1.5.0",
        },
    },
    versions = {
        ["1.4.2"] = {
            digests = {
                ["aarch64-linux"] = "9c5d1d0d800f72e80d35f6731fa3a80435f5a1af08af900a6b77142600e19395",
                ["aarch64-macos"] = "9c5d1d0d800f72e80d35f6731fa3a80435f5a1af08af900a6b77142600e19395",
                ["x86_64-linux"] = "9c5d1d0d800f72e80d35f6731fa3a80435f5a1af08af900a6b77142600e19395",
            },
        },
        ["1.5.0"] = {
            digests = {
                ["aarch64-linux"] = "b69036fa3d0d44e5097e60bb866710b6c0dbd3b8864c61915a8ce16d17aa2ba4",
                ["aarch64-macos"] = "b69036fa3d0d44e5097e60bb866710b6c0dbd3b8864c61915a8ce16d17aa2ba4",
                ["x86_64-linux"] = "b69036fa3d0d44e5097e60bb866710b6c0dbd3b8864c61915a8ce16d17aa2ba4",
            },
        },
    },
}
