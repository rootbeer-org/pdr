return {
    name = "zellij",
    description = "Manage terminal workspaces and sessions",
    homepage = "https://zellij.dev",
    recipe_maintainers = { "tale" },
    default_license = "MIT",
    upstream = {
        github = "zellij-org/zellij",
        repository_id = 292014229,
        tag = "v{version}",
    },
    prebuilt = {
        github = "zellij-org/zellij",
        tag = "v{version}",
        asset = "zellij-{target}.tar.gz",
    },
    outputs = {
        bins = { "zellij" },
        checks = {
            { "zellij", "--version" },
            { "zellij", "--help" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            target = "aarch64-unknown-linux-musl",
            default_version = "0.46.1",
        },
        ["aarch64-macos"] = {
            target = "aarch64-apple-darwin",
            default_version = "0.46.1",
        },
        ["x86_64-linux"] = {
            target = "x86_64-unknown-linux-musl",
            default_version = "0.46.1",
        },
    },
    versions = {
        ["0.46.0"] = {
            digests = {
                ["aarch64-linux"] = "c416b3d29ec9c71baf8754fe66663afe4f615395895e3f9b8b6e3bd0f7042427",
                ["aarch64-macos"] = "716a1c7887be83cc813900012a156a4d8e0ee1468ac56c58a299c9d8898cdc90",
                ["x86_64-linux"] = "a8ee599eb357b6142443c91506a4ece3aa8811cb75dcf2b28d194bd66853c79d",
            },
        },
        ["0.46.1"] = {
            digests = {
                ["aarch64-linux"] = "5371af1eae34a22da0fdc0a2d4c4bff648e3e75345adb341f14d93d678487c5c",
                ["aarch64-macos"] = "97ace8e179b98576debd963870424cf208e1ef4fc9bd6180e3c73ff1d798087d",
                ["x86_64-linux"] = "1633211357c236053b51d1ae6415c23f7ff71aaae8e087315e499ceca1b17fa4",
            },
            trees = {
                ["aarch64-linux"] = "9005387097452bb5e9817aa28cee802030a5f70586e6e33295f421dfeb1709a1",
                ["aarch64-macos"] = "a31047499a845dc681c6fe0e50a701d411694f53c9e0537e40eb1bcdcd3fdb73",
                ["x86_64-linux"] = "74d82b08d57678e29e414a41f897a6d66c286f550d595ffb1fcc9711dddda0f6",
            },
        },
    },
}
