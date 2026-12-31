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
            default_version = "2026.12.23",
        },
        ["aarch64-macos"] = {
            target = "macos-arm64",
            default_version = "2026.12.23",
        },
        ["x86_64-linux"] = {
            target = "linux-x64-musl",
            default_version = "2026.12.23",
        },
    },
    versions = {
        ["2026.12.22"] = {
            digests = {
                ["aarch64-linux"] = "36a8231f3bd4a039af5167520d90b33c1b65e29f25325c8e88e52442ec8be491",
                ["aarch64-macos"] = "5f069de9007abb83030a9044e1c5e421fc42e2608b7ead4a60b7409ac359802d",
                ["x86_64-linux"] = "2b71bacb92c5f924d7a56ca3ec5e2cf7751d8910ea13fff583a4b3716d732274",
            },
            trees = {
                ["aarch64-linux"] = "1b234f0fad60497ad2abe48b10355c34cff08013ae4fd1dd7c3dc3ba50f75623",
                ["aarch64-macos"] = "9df93579d2950f2f25c43b3da6238b8fac95beb4a6f72dd77cc46ee489739a82",
                ["x86_64-linux"] = "99fe84508da717063f9d5da13e4db751099f31a91b51628553a6b699673efcc1",
            },
        },
        ["2026.12.23"] = {
            digests = {
                ["aarch64-linux"] = "316d9ae3f00eb38fee9269716a273af5153f40442be89bc96e5809686a005327",
                ["aarch64-macos"] = "5c835c0f3e5705081981ab4e60eb53a7dfe9a16c92b63f3109af35c10b54ccaf",
                ["x86_64-linux"] = "5f8884b5634a895fd188c57975950b7e75a9f3f22e343d9d32c2ccc369e08b57",
            },
            trees = {
                ["aarch64-linux"] = "da3e909fa04a4be1be930b1539d9f81f7af27a5045b22ac025c7acd133463a93",
                ["aarch64-macos"] = "27253cec680dc1e9d4f60861f5cf87f3f304aa92f9f7bb9303b0b45d79a24f87",
                ["x86_64-linux"] = "ece89e577abccc89256bc274e4affb32f2af1318aa6de657a3936e9d14cca3ca",
            },
        },
    },
}
