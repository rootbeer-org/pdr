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
            default_version = "2027.1.1",
        },
        ["aarch64-macos"] = {
            target = "macos-arm64",
            default_version = "2027.1.1",
        },
        ["x86_64-linux"] = {
            target = "linux-x64-musl",
            default_version = "2027.1.1",
        },
    },
    versions = {
        ["2026.12.23"] = {
            digests = {
                ["aarch64-linux"] = "316d9ae3f00eb38fee9269716a273af5153f40442be89bc96e5809686a005327",
                ["aarch64-macos"] = "5c835c0f3e5705081981ab4e60eb53a7dfe9a16c92b63f3109af35c10b54ccaf",
                ["x86_64-linux"] = "5f8884b5634a895fd188c57975950b7e75a9f3f22e343d9d32c2ccc369e08b57",
            },
            trees = {
                ["aarch64-linux"] = "da3e909fa04a4be1be930b1539d9f81f7af27a5045b22ac025c7acd133463a93",
                ["aarch64-macos"] = "27253cec680dc1e9d4f60861f5cf87f3f304aa92f9f7bb9303b0b45d79a24f87",
                ["x86_64-linux"] = "ece89e577abccc89256bc274e4affb32f2af1318aa6de657a3936e9d14cca3ca",
            },
        },
        ["2027.1.1"] = {
            digests = {
                ["aarch64-linux"] = "97e10f5ddbbdb56bc4f1c704bf00aa7dc526b551198e786d0db849fb676ec930",
                ["aarch64-macos"] = "cf61f5b6c01fe2616919759cfdecb4e730837a5b83f49ce2fe974ac16ea72de6",
                ["x86_64-linux"] = "8c3cf5b2b0136b54d6f4d2eb0c560a4d7b54adb93fbeb1619529a06ffc9a166f",
            },
            trees = {
                ["aarch64-linux"] = "55e3d85fdbc51d2431162d9be3aea60ef64bf5eda50847aff4be1072c254752d",
                ["aarch64-macos"] = "540d4affe602681f4a496fd337bbed02c17fc5fbdc315a24293ea58ac2a8f739",
                ["x86_64-linux"] = "17282a2346ff3645ddd1c7e215fc101c41fc36072a7ea610e110c9d8a34a81cd",
            },
        },
    },
}
