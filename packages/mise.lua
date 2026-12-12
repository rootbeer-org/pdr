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
            default_version = "2026.12.7",
        },
        ["aarch64-macos"] = {
            target = "macos-arm64",
            default_version = "2026.12.7",
        },
        ["x86_64-linux"] = {
            target = "linux-x64-musl",
            default_version = "2026.12.7",
        },
    },
    versions = {
        ["2026.12.6"] = {
            digests = {
                ["aarch64-linux"] = "e32ee2b14b1576ec934e1faf711b087f2a38b85404cf47cda388bc5d22948986",
                ["aarch64-macos"] = "6d227bb105a16b01d4a60b3c91c2a9e65787657dbefb30c5569b66548d064e51",
                ["x86_64-linux"] = "63f11b397341161da357890df744606eae4734f8adfa9253ffefc6c106590424",
            },
            trees = {
                ["aarch64-linux"] = "62f422ac06719c1c303d0192cb364a779ba6c1aa943954cad7fa3eb4f074c67e",
                ["aarch64-macos"] = "5cd9c71900777f07676de171a1eb8470e0733b2be1d8b87d3090a9b233bfe1ff",
                ["x86_64-linux"] = "9ec0a983393214602027244950cf429820d3bc149954694884d0b3f9abdbc3c5",
            },
        },
        ["2026.12.7"] = {
            digests = {
                ["aarch64-linux"] = "deaef2c7fcef7ff26f54e7f4b0d4108f8878a34ea8f9c960b1c6354532a7cdf8",
                ["aarch64-macos"] = "7cbd0558282ef21460144b5e0f12a4b2fdcf2bc86b958dd81f7f2a21e6db6a8c",
                ["x86_64-linux"] = "91b64fe04d0d23b32c52d8045e41872c680f7d5710e1c5f387da4b84c037f907",
            },
            trees = {
                ["aarch64-linux"] = "d47a87f1887afbf4447ca8f0d99f8b78cfdf57ff81d77b788dd50bd74ddde868",
                ["aarch64-macos"] = "8653044c0086f3ea05c0f2b4ed63e29963365ca2295fe73612874e8325364548",
                ["x86_64-linux"] = "bc75ddf478b4f3dbfa39a99c0de89f5c2ed344fb8f0a10371738af06e145fdef",
            },
        },
    },
}
