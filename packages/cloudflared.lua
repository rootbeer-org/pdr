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
            default_version = "2026.12.1",
        },
        ["aarch64-macos"] = {
            default_version = "2026.12.1",
        },
        ["x86_64-linux"] = {
            default_version = "2026.12.1",
        },
    },
    versions = {
        ["2026.12.0"] = {
            digests = {
                ["aarch64-linux"] = "9fc06845ea8ca992ecdfb08874253a38020bb978693b4446822f8f004d19547f",
                ["aarch64-macos"] = "9fc06845ea8ca992ecdfb08874253a38020bb978693b4446822f8f004d19547f",
                ["x86_64-linux"] = "9fc06845ea8ca992ecdfb08874253a38020bb978693b4446822f8f004d19547f",
            },
        },
        ["2026.12.1"] = {
            digests = {
                ["aarch64-linux"] = "dfe0d9e3d3f7bdd497109f6238db745246f11ddd07366fb780438d79fd62ae1e",
                ["aarch64-macos"] = "dfe0d9e3d3f7bdd497109f6238db745246f11ddd07366fb780438d79fd62ae1e",
                ["x86_64-linux"] = "dfe0d9e3d3f7bdd497109f6238db745246f11ddd07366fb780438d79fd62ae1e",
            },
        },
    },
}
