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
            default_version = "0.46.2",
        },
        ["aarch64-macos"] = {
            target = "aarch64-apple-darwin",
            default_version = "0.46.2",
        },
        ["x86_64-linux"] = {
            target = "x86_64-unknown-linux-musl",
            default_version = "0.46.2",
        },
    },
    versions = {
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
        ["0.46.2"] = {
            digests = {
                ["aarch64-linux"] = "41684daf7323b9912507081ad39b25217a255d2e0113e65da6f04c8b33143d76",
                ["aarch64-macos"] = "3131cbb3b616d1ff841b1c6da15dd567a5897e8a0650e1b26f64f792faaf607a",
                ["x86_64-linux"] = "f2b958c18cbb44dd05b6bc470e49fa96e1e20954de2b7c6436f9e8f2afc0e838",
            },
            trees = {
                ["aarch64-linux"] = "878ac29bced12f5247cf240208f244f5d5a542eb400ab6de4db8cf1d2c05916e",
                ["aarch64-macos"] = "d0fd676a5add2f6df82a5856e1ef91e69c5d4b27e0d6ac5596394ac5b217f749",
                ["x86_64-linux"] = "77de3ee243ac34eb75a9ebd885869401ccc844d2463eddbb0b7d99f7dfcc5218",
            },
        },
    },
}
