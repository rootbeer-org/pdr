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
            default_version = "2026.12.6",
        },
        ["aarch64-macos"] = {
            target = "macos-arm64",
            default_version = "2026.12.6",
        },
        ["x86_64-linux"] = {
            target = "linux-x64-musl",
            default_version = "2026.12.6",
        },
    },
    versions = {
        ["2026.11.12"] = {
            digests = {
                ["aarch64-linux"] = "bd5adc3eaaaa886eac1be7a9f68c722c691ed05177b0169fe1ac944d0b47d177",
                ["aarch64-macos"] = "f7bd19aa4e6b7a58d7296f98e2c6af68b2e2643dfd608b0bc46c2b5fdbc8749b",
                ["x86_64-linux"] = "4c15d9027d11e85c03c10341cc56d70d8ef31f03db6f82737d7117aec30edb05",
            },
        },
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
    },
}
