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
            default_version = "2026.12.10",
        },
        ["aarch64-macos"] = {
            target = "macos-arm64",
            default_version = "2026.12.10",
        },
        ["x86_64-linux"] = {
            target = "linux-x64-musl",
            default_version = "2026.12.10",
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
        ["2026.12.9"] = {
            digests = {
                ["aarch64-linux"] = "17c6a007627a0265b924368d52377bea1709a31dc9d623f19a85c2ccb10e882a",
                ["aarch64-macos"] = "e0a31271438508c2de0fa2318ee1005cc0f0ecefd2be02b294fd18d8f1e99986",
                ["x86_64-linux"] = "1ecf29db3e9d972e4b4a8871029c180c7c53b674d76bc2f8aa27961d059559b0",
            },
            trees = {
                ["aarch64-linux"] = "fb6c1439fa316b5007bc3fcab0ec36d76f929b2ddabf653356ee51fefe620f19",
                ["aarch64-macos"] = "296c4e5ed4259fb996e07493db114289a8108291bb1df6bc89cbbd9b6ca5b8c8",
                ["x86_64-linux"] = "121d36439566daea20cf6019825f3fd5df895a8d067eb5f0c327b08da5c9b312",
            },
        },
    },
}
