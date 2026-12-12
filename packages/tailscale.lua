return {
    name = "tailscale",
    description = "Connect devices over a private WireGuard mesh network",
    homepage = "https://tailscale.com",
    recipe_maintainers = { "tale" },
    default_license = "BSD-3-Clause",
    upstream = {
        github = "tailscale/tailscale",
        repository_id = 237523442,
        tag = "v{version}",
    },
    source = {
        url = "https://codeload.github.com/tailscale/tailscale/tar.gz/refs/tags/{tag}",
        archive = "tar.gz",
        strip_prefix = "tailscale-{version}",
    },
    build = {
        backend = "go",
        go = {
            binaries = {
                tailscale = "./cmd/tailscale",
                tailscaled = "./cmd/tailscaled",
            },
            variables = {
                ["tailscale.com/version.gitCommitStamp"] = "{commit}",
                ["tailscale.com/version.longStamp"] = "{version}",
                ["tailscale.com/version.shortStamp"] = "{version}",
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
        bins = { "tailscale", "tailscaled" },
        checks = {
            { "tailscale", "version" },
            { "tailscaled", "--version" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            default_version = "1.106.5",
        },
        ["aarch64-macos"] = {
            default_version = "1.106.5",
        },
        ["x86_64-linux"] = {
            default_version = "1.106.5",
        },
    },
    versions = {
        ["1.106.4"] = {
            digests = {
                ["aarch64-linux"] = "6bfa4ff98d97323bce5d6628b02263f6aa01ca9e956bcea1483ac8f68165a66b",
                ["aarch64-macos"] = "6bfa4ff98d97323bce5d6628b02263f6aa01ca9e956bcea1483ac8f68165a66b",
                ["x86_64-linux"] = "6bfa4ff98d97323bce5d6628b02263f6aa01ca9e956bcea1483ac8f68165a66b",
            },
            commit = "495fc46e0376ace00c2c941cafd9d43a7be01e73",
        },
        ["1.106.5"] = {
            digests = {
                ["aarch64-linux"] = "bd66c6e2f1ab47b34c648d701ec3c3e0c47ac18dbaf2d49182328c7bee08f450",
                ["aarch64-macos"] = "bd66c6e2f1ab47b34c648d701ec3c3e0c47ac18dbaf2d49182328c7bee08f450",
                ["x86_64-linux"] = "bd66c6e2f1ab47b34c648d701ec3c3e0c47ac18dbaf2d49182328c7bee08f450",
            },
            commit = "9427c4b5d01e9f0374794cfa58dd3afd987f617a",
        },
    },
}
