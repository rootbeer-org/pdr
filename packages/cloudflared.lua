return {
    name = "cloudflared",
    description = "Connect services through Cloudflare Tunnel",
    homepage = "https://github.com/cloudflare/cloudflared",
    recipe_maintainers = { "tale" },
    default_license = "Apache-2.0",
    upstream = {
        github = "cloudflare/cloudflared",
        repository_id = 106867604,
        tag = "{version}",
    },
    source = {
        url = "https://codeload.github.com/cloudflare/cloudflared/tar.gz/refs/tags/{tag}",
        archive = "tar.gz",
        strip_prefix = "cloudflared-{version}",
    },
    build = {
        backend = "go",
        go = {
            binaries = {
                cloudflared = "./cmd/cloudflared",
            },
            variables = {
                ["github.com/cloudflare/cloudflared/cmd/cloudflared/updater.BuiltForPackageManager"] = "rootbeer",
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
        bins = { "cloudflared" },
        checks = {
            { "cloudflared", "--version" },
            { "cloudflared", "tunnel", "--help" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            default_version = "2026.12.2",
        },
        ["aarch64-macos"] = {
            default_version = "2026.12.2",
        },
        ["x86_64-linux"] = {
            default_version = "2026.12.2",
        },
    },
    versions = {
        ["2026.12.1"] = {
            digests = {
                ["aarch64-linux"] = "dfe0d9e3d3f7bdd497109f6238db745246f11ddd07366fb780438d79fd62ae1e",
                ["aarch64-macos"] = "dfe0d9e3d3f7bdd497109f6238db745246f11ddd07366fb780438d79fd62ae1e",
                ["x86_64-linux"] = "dfe0d9e3d3f7bdd497109f6238db745246f11ddd07366fb780438d79fd62ae1e",
            },
        },
        ["2026.12.2"] = {
            digests = {
                ["aarch64-linux"] = "e3d378cd68010c3f911b9ca33b3b3ea434de21ad5b0863ed5ceecaa311247a4a",
                ["aarch64-macos"] = "e3d378cd68010c3f911b9ca33b3b3ea434de21ad5b0863ed5ceecaa311247a4a",
                ["x86_64-linux"] = "e3d378cd68010c3f911b9ca33b3b3ea434de21ad5b0863ed5ceecaa311247a4a",
            },
        },
    },
}
