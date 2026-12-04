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
            default_version = "2026.12.0",
        },
        ["aarch64-macos"] = {
            default_version = "2026.12.0",
        },
        ["x86_64-linux"] = {
            default_version = "2026.12.0",
        },
    },
    versions = {
        ["2026.11.2"] = {
            digests = {
                ["aarch64-linux"] = "e135894809a639d248f46636088ea8b659ed4d063be4873a541b2d9c2de36790",
                ["aarch64-macos"] = "e135894809a639d248f46636088ea8b659ed4d063be4873a541b2d9c2de36790",
                ["x86_64-linux"] = "e135894809a639d248f46636088ea8b659ed4d063be4873a541b2d9c2de36790",
            },
        },
        ["2026.12.0"] = {
            digests = {
                ["aarch64-linux"] = "9fc06845ea8ca992ecdfb08874253a38020bb978693b4446822f8f004d19547f",
                ["aarch64-macos"] = "9fc06845ea8ca992ecdfb08874253a38020bb978693b4446822f8f004d19547f",
                ["x86_64-linux"] = "9fc06845ea8ca992ecdfb08874253a38020bb978693b4446822f8f004d19547f",
            },
        },
    },
}
