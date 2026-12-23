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
            default_version = "1.106.8",
        },
        ["aarch64-macos"] = {
            default_version = "1.106.8",
        },
        ["x86_64-linux"] = {
            default_version = "1.106.8",
        },
    },
    versions = {
        ["1.106.7"] = {
            digests = {
                ["aarch64-linux"] = "2d94275c1370e6cf1e759fb292ba2b9907cf96de53094b9af19b12ae52abc38e",
                ["aarch64-macos"] = "2d94275c1370e6cf1e759fb292ba2b9907cf96de53094b9af19b12ae52abc38e",
                ["x86_64-linux"] = "2d94275c1370e6cf1e759fb292ba2b9907cf96de53094b9af19b12ae52abc38e",
            },
            commit = "d2641f8fb86254fe12d145ff57e6846603ef0257",
        },
        ["1.106.8"] = {
            digests = {
                ["aarch64-linux"] = "03f7b9839044999983fdf4fa7e81136c8e7c4c192506fba1dc46b6dfcc71e662",
                ["aarch64-macos"] = "03f7b9839044999983fdf4fa7e81136c8e7c4c192506fba1dc46b6dfcc71e662",
                ["x86_64-linux"] = "03f7b9839044999983fdf4fa7e81136c8e7c4c192506fba1dc46b6dfcc71e662",
            },
            commit = "0b1472be1ee128b85c6214f3076941d7ac5f877e",
        },
    },
}
