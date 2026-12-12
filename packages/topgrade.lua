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
            default_version = "18.0.0",
        },
        ["aarch64-macos"] = {
            target = "aarch64-apple-darwin",
            default_version = "18.0.0",
        },
        ["x86_64-linux"] = {
            target = "x86_64-unknown-linux-musl",
            default_version = "18.0.0",
        },
    },
    versions = {
        ["17.17.0"] = {
            digests = {
                ["aarch64-linux"] = "10cccced7dd5bf1f27cbc7b8b333ea5f7bbbf818290b0a2452aa947f4dd01c08",
                ["aarch64-macos"] = "8954d5ab7f559420be7cf4c6b4f10145abdb84e16d47d0379d42aa9c89de592b",
                ["x86_64-linux"] = "41c3e9e79ae7274461bad910401545250ffca1240805a55266270ef0af85c313",
            },
        },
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
    },
}
