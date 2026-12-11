return {
    name = "dust",
    aliases = { "du-dust" },
    description = "Inspect directory disk usage",
    homepage = "https://github.com/bootandy/dust",
    recipe_maintainers = { "tale" },
    default_license = "Apache-2.0",
    upstream = {
        github = "bootandy/dust",
        repository_id = 125563061,
        tag = "v{version}",
    },
    prebuilt = {
        github = "bootandy/dust",
        tag = "v{version}",
        asset = "dust-{tag}-{target}.tar.gz",
    },
    outputs = {
        bins = { "dust" },
        checks = {
            { "dust", "--version" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            target = "aarch64-unknown-linux-musl",
            default_version = "1.2.8",
        },
        ["aarch64-macos"] = {
            target = "aarch64-apple-darwin",
            default_version = "1.2.8",
        },
        ["x86_64-linux"] = {
            target = "x86_64-unknown-linux-musl",
            default_version = "1.2.8",
        },
    },
    versions = {
        ["1.2.7"] = {
            digests = {
                ["aarch64-linux"] = "4c8ebaf224179bfd42db45d8a50fd5304bbd89532eda94db684d309c7b734ed6",
                ["aarch64-macos"] = "38e1b3b4e5e6a5cdb044b5fdb32ea45f18dc78276711796214806f20f7705a99",
                ["x86_64-linux"] = "2f1a1106f1f14c0b684b2f0a5f4482c6d53e07a871df4afc11e3b91ade300b55",
            },
        },
        ["1.2.8"] = {
            digests = {
                ["aarch64-linux"] = "02140655d64a490e1b1486ae4b55ff797c2e69666e1993cc3c42a2885e169d3c",
                ["aarch64-macos"] = "829b1223d968ec84b7e0f2374971f77a9b7443d99a7dfbbaa68bc374a0fe8a93",
                ["x86_64-linux"] = "4480bb9a3936f23cd9a1d5681618821f7f431ae47af0794be99f2baa5a88a60f",
            },
            trees = {
                ["aarch64-linux"] = "88e7659e1e4166226223320d612fb5f9016322ee81f85c7fa4b9b56124ac0f35",
                ["aarch64-macos"] = "d0c6cf778dc7cf4308be9b2011db82ab91b412d9487759e9b17ff89e0e73da4f",
                ["x86_64-linux"] = "8ff3f56148061a1c1bc9a8154f0af306ee598b892a7964e6f3b44b23cef738b9",
            },
        },
    },
}
