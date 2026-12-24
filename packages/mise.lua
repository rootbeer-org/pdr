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
            default_version = "2026.12.16",
        },
        ["aarch64-macos"] = {
            target = "macos-arm64",
            default_version = "2026.12.16",
        },
        ["x86_64-linux"] = {
            target = "linux-x64-musl",
            default_version = "2026.12.16",
        },
    },
    versions = {
        ["2026.12.15"] = {
            digests = {
                ["aarch64-linux"] = "4fd69a7c51495ec97d24f301087c101de8e59b6289f73d848dced8fd6c3c77b2",
                ["aarch64-macos"] = "faabf95980a7394b976e059c09f95d33cc25ea2f7f896950e3d80103bc8520e4",
                ["x86_64-linux"] = "879d75bb6ce93f4845ca8ff1e0923f8930f38c80b622c5738d4724c7ae946854",
            },
            trees = {
                ["aarch64-linux"] = "d86ab22ced8f05d38d0f0155717235449b45075a1bb0af884cde31a3dcd701fe",
                ["aarch64-macos"] = "c5f309b0c6c1d4f2d366520ef43305ed772fba3efc20d528aa0bba6259915290",
                ["x86_64-linux"] = "4d2afc307f0fdb97c69a3f0fb7b8b67dbe048a9f611906e3fa45be697b1c9293",
            },
        },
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
    },
}
