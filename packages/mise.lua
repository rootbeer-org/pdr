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
            default_version = "2026.12.13",
        },
        ["aarch64-macos"] = {
            target = "macos-arm64",
            default_version = "2026.12.13",
        },
        ["x86_64-linux"] = {
            target = "linux-x64-musl",
            default_version = "2026.12.13",
        },
    },
    versions = {
        ["2026.12.11"] = {
            digests = {
                ["aarch64-linux"] = "ba37e7d4a2ded0573c2af2d452682fab31a59aa15f2dca45522c8a4e89859b12",
                ["aarch64-macos"] = "b3fc7c3d638c57dbf6890080f8e1369818eea3487bf82d2df6324cdeadb2d6b2",
                ["x86_64-linux"] = "b9464728d59d6d2bb407388d1cdb7d6e0cdb92dbb2e78255f1549c3b20e38687",
            },
            trees = {
                ["aarch64-linux"] = "0631da1ccb168a808af396bf4b7e7882d460a09c62fe21ccbca98035f74c3d4e",
                ["aarch64-macos"] = "486b59fb20b05ab96f40dadccb7d52aa2c38c015db590ba4ef5ba3b5736fff76",
                ["x86_64-linux"] = "bc5794e66f51483b29f165ab5683b621cca6fd870aa1da4cfe1f8fe328ede29b",
            },
        },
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
    },
}
