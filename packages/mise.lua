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
            default_version = "2026.12.11",
        },
        ["aarch64-macos"] = {
            target = "macos-arm64",
            default_version = "2026.12.11",
        },
        ["x86_64-linux"] = {
            target = "linux-x64-musl",
            default_version = "2026.12.11",
        },
    },
    versions = {
        ["2026.12.10"] = {
            digests = {
                ["aarch64-linux"] = "1e655f5f145789f076b2865b06b47a8f84db26ecc9449c9b864babf938a1957d",
                ["aarch64-macos"] = "45d5e43764a2382a7e8eb32341d38b5d1fd7269eb3208ded959fdf02a6c06c50",
                ["x86_64-linux"] = "00f2ca162da3c37aca3a479d23251f3e89710200827ba223d743405d0426a93f",
            },
            trees = {
                ["aarch64-linux"] = "f99413502b1b11f22e73911b5bf308126be2546f154b7db1b8a555d1d1a8ed38",
                ["aarch64-macos"] = "6403e6431499871f69dd0f4bbcdee22e2a6e6e5fcbc6d669a55e17bb1a139da3",
                ["x86_64-linux"] = "1a74c2fce87fb2b45d987c6555c8275be91e267e284b11f1ea2f68bda4dc590a",
            },
        },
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
    },
}
