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
            default_version = "2026.12.22",
        },
        ["aarch64-macos"] = {
            target = "macos-arm64",
            default_version = "2026.12.22",
        },
        ["x86_64-linux"] = {
            target = "linux-x64-musl",
            default_version = "2026.12.22",
        },
    },
    versions = {
        ["2026.12.21"] = {
            digests = {
                ["aarch64-linux"] = "08f62264fa65d275b898fce61d66516658825fa644e0852673955565c60d6fa3",
                ["aarch64-macos"] = "05b0019c653bd3b1581c964a002a3c9719c8010d4b0d478df74658aad9e59d2c",
                ["x86_64-linux"] = "b6902dbe399d482f7caecdd7115d674d029a522267854e3986f399868bc30db1",
            },
            trees = {
                ["aarch64-linux"] = "33d31c3b1a3de4b0e29744895b176b757db8d3016b26ed9ded1bde8fdd853dc5",
                ["aarch64-macos"] = "c1e7e8f3224c361960200fa44eb315a6e18e2220cef38f7513b5a33ac16446ca",
                ["x86_64-linux"] = "dc3ce6ca9a82ba02a2f2a21891db86d92475cd081a74371009779091865423e7",
            },
        },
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
    },
}
