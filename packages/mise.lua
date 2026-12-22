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
            default_version = "2026.12.15",
        },
        ["aarch64-macos"] = {
            target = "macos-arm64",
            default_version = "2026.12.15",
        },
        ["x86_64-linux"] = {
            target = "linux-x64-musl",
            default_version = "2026.12.15",
        },
    },
    versions = {
        ["2026.12.14"] = {
            digests = {
                ["aarch64-linux"] = "251c320a4937b4d44c70867df0b93664d4f8e50945aab29c00e28f8df3f9566b",
                ["aarch64-macos"] = "57ee48b83441b48cecab84b88037f114621befa97ec0b67eba05d10a63155548",
                ["x86_64-linux"] = "aa3cf13ad70b17d66a224be64f00c8c655163d6c737bdffab97e52468fae2f6c",
            },
            trees = {
                ["aarch64-linux"] = "f323afca7df5c4c5c29dbbe1305fd64ef7f3d62a3410952703fe23148fe39e6b",
                ["aarch64-macos"] = "459a04e8c5cd469f9e414e62527fc1ecdc03bb56460ed64e57099b97b7e3cd84",
                ["x86_64-linux"] = "e0e41fbdb3f9375f0d224332d6e48a3f721c01b0901471b5572a92ba53a5ec52",
            },
        },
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
    },
}
