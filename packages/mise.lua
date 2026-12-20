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
            default_version = "2026.12.14",
        },
        ["aarch64-macos"] = {
            target = "macos-arm64",
            default_version = "2026.12.14",
        },
        ["x86_64-linux"] = {
            target = "linux-x64-musl",
            default_version = "2026.12.14",
        },
    },
    versions = {
        ["2026.12.13"] = {
            digests = {
                ["aarch64-linux"] = "328f3e0ef8eb62a82cd62ec459497fcdd2a1f0d02d9a52477bb2f4dc51bad645",
                ["aarch64-macos"] = "28f0476c7b4f4880527ee8beda65250a8bed38b3e876fdad01fbc2553a22eb5b",
                ["x86_64-linux"] = "db6c2ed1752164112395264edbf1767cee81b4cd1c236458e66dca840c61d9f7",
            },
            trees = {
                ["aarch64-linux"] = "5d174cd602f2c31b5aa11ee76e567a608ee677eeb6b1fcb9d53f41b23850df2c",
                ["aarch64-macos"] = "ae6f9b93fc6d6227655cf5b353d87ae31f1923d81bf133c1947052db1099edd3",
                ["x86_64-linux"] = "e52cf412e5f8f13e5c4e1c985c5b5bbe7eb61304de9f3d71cc3a312ff8244d27",
            },
        },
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
    },
}
