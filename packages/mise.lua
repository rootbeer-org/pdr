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
            default_version = "2026.12.21",
        },
        ["aarch64-macos"] = {
            target = "macos-arm64",
            default_version = "2026.12.21",
        },
        ["x86_64-linux"] = {
            target = "linux-x64-musl",
            default_version = "2026.12.21",
        },
    },
    versions = {
        ["2026.12.20"] = {
            digests = {
                ["aarch64-linux"] = "a43a4e69cda13177885023bc9762b64ce47ecbeea66b96d3f8d1142c3d1f5f24",
                ["aarch64-macos"] = "5acb1f105fadf7ac29fd6f7fa221db5fd36c0e4e891d09f90b73442ecf37006b",
                ["x86_64-linux"] = "9c9638526c9fdaab0391c2b0deb10d53fde194ef2187d34b052b83b015de7770",
            },
            trees = {
                ["aarch64-linux"] = "bda520699999954b76a38e1c648dcc3e397baadd6791cda357c3d8a684f3e727",
                ["aarch64-macos"] = "483cb04b2dd8b44d1178aa23fa3343876a26a59af8013564e9306dc9422489cc",
                ["x86_64-linux"] = "a5e45276ef1b8dfe193033e33e5315250969157d9baac8a6c19c476590555c25",
            },
        },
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
    },
}
