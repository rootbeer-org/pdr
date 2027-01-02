return {
    name = "topgrade",
    description = "Update installed tools and packages",
    homepage = "https://github.com/topgrade-rs/topgrade",
    recipe_maintainers = { "tale" },
    default_license = "GPL-3.0-or-later",
    upstream = {
        github = "topgrade-rs/topgrade",
        repository_id = 549714010,
        tag = "v{version}",
    },
    prebuilt = {
        github = "topgrade-rs/topgrade",
        tag = "v{version}",
        asset = "topgrade-{tag}-{target}.tar.gz",
    },
    outputs = {
        bins = { "topgrade" },
        checks = {
            { "topgrade", "--version" },
            { "topgrade", "--help" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            target = "aarch64-unknown-linux-musl",
            default_version = "18.1.1",
        },
        ["aarch64-macos"] = {
            target = "aarch64-apple-darwin",
            default_version = "18.1.1",
        },
        ["x86_64-linux"] = {
            target = "x86_64-unknown-linux-musl",
            default_version = "18.1.1",
        },
    },
    versions = {
        ["18.0.0"] = {
            digests = {
                ["aarch64-linux"] = "dcdac31c1ab0855a7bc086e9b5b3ad04b911e3796bf3bb8316279a218643f897",
                ["aarch64-macos"] = "a6776a3e7ec4446d182982a0cd05fb517bf809d96b1bb7cfcb96d4d13bd0986e",
                ["x86_64-linux"] = "5a9e9f1157aad97183a6f82face87ce59c2a297405ccc621eef940cb61aafbb3",
            },
            trees = {
                ["aarch64-linux"] = "4fb849a6a9e0d0e9d59c8244c2c0df3d4a814010080ce0085859b1682b5a0f5f",
                ["aarch64-macos"] = "5fc1d1b1468b902e93fd43a3b6b356a62fe3fe096726b2eb6b03940e0d4417af",
                ["x86_64-linux"] = "bea524f62a830f75fbbf468ba0fd56179cf3c3e6d858b80758c056615c2cb830",
            },
        },
        ["18.1.1"] = {
            digests = {
                ["aarch64-linux"] = "bded03a32fcce567ebdcaf69a84f589e0267e0ad71440f87afcc0be41d8ad9ab",
                ["aarch64-macos"] = "ffe4d9498a6b39ac4940517a6f029e2f4417854fd989943140dd1098613188d6",
                ["x86_64-linux"] = "0cdbc7249341ba519e6d6b544eed14381e6c7800a9900c2255acff35f979822e",
            },
            trees = {
                ["aarch64-linux"] = "729d7069ae0152b1e1dc1c3f2d07b2dbfbe0172a93e3b5f3960b2b0c5e06e33f",
                ["aarch64-macos"] = "d11c0f809875a1d531c61f0a25e667c651484d2a3cf26ba3c9a818581661e301",
                ["x86_64-linux"] = "2327cd4e47c4d0bf8ea93a409e39ac6f6fee11ee632febc5596d241d361891f9",
            },
        },
    },
}
