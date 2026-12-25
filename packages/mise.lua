return {
    name = "mise",
    description = "Manage development tools and tasks",
    homepage = "https://mise.jdx.dev",
    recipe_maintainers = { "tale" },
    default_license = "MIT",
    upstream = {
        github = "jdx/mise",
        repository_id = 586920414,
        tag = "v{version}",
    },
    prebuilt = {
        github = "jdx/mise",
        tag = "v{version}",
        asset = "mise-{tag}-{target}.tar.gz",
    },
    outputs = {
        bins = { "mise" },
        checks = {
            { "mise", "--version" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            target = "linux-arm64-musl",
            default_version = "2026.12.18",
        },
        ["aarch64-macos"] = {
            target = "macos-arm64",
            default_version = "2026.12.18",
        },
        ["x86_64-linux"] = {
            target = "linux-x64-musl",
            default_version = "2026.12.18",
        },
    },
    versions = {
        ["2026.12.16"] = {
            digests = {
                ["aarch64-linux"] = "c11d6d4fcf3b59ec5e34d72385e43213f4f6be88a66a11cf56e887d23b0c26d2",
                ["aarch64-macos"] = "3ec9e272d3ece7deaa1170ffd962bea577cd5ed48ee26dcc1b7f7e821549824b",
                ["x86_64-linux"] = "a19514b3e813d5352a5399372dcfbb128d3041429491f2d743091253ef1f780e",
            },
            trees = {
                ["aarch64-linux"] = "167c52d9ef85d531c1971cbefc91f25dea9809636433babd19334f040afd5b3e",
                ["aarch64-macos"] = "7dd053c2798d95f4080de9485685481c006282d1fe6faf5265f6605985009c66",
                ["x86_64-linux"] = "bbcc8200c46d5241ee726d83a1fb805964961741500f625a961d09deb6f053be",
            },
        },
        ["2026.12.18"] = {
            digests = {
                ["aarch64-linux"] = "1e267ea95f1f0e93cf4f6680ab571056137983e46086ad7ead94c2e4fa191c15",
                ["aarch64-macos"] = "f150c7a0dd4ae3fe45515fc341afba7bd783990e71a72323e80db7bd8e481e33",
                ["x86_64-linux"] = "fb85ca19c97b380c478f422ae12cdcfa2d3e9eab474f77d680f1fb45969a8ce2",
            },
            trees = {
                ["aarch64-linux"] = "fd81b1a0d13b941dabcc76accdaca0a7e442aac7acbee22b9189acaf7cbf4a89",
                ["aarch64-macos"] = "e3737f1d0ac44b3aa84e074916b92c39538fcb2918c700b3d5f9cd0f1c57a532",
                ["x86_64-linux"] = "db7ce2f4b129c0f88363b045cc6bc793606ac73d5fabc5c1f7604a0c8faac1bb",
            },
        },
    },
}
