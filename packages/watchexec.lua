return {
    name = "watchexec",
    description = "Run commands when files change",
    homepage = "https://watchexec.github.io",
    recipe_maintainers = { "tale" },
    default_license = "Apache-2.0",
    upstream = {
        github = "watchexec/watchexec",
        repository_id = 68546136,
        tag = "v{version}",
    },
    prebuilt = {
        github = "watchexec/watchexec",
        tag = "v{version}",
        asset = "watchexec-{version}-{target}.tar.xz",
    },
    outputs = {
        bins = { "watchexec" },
        checks = {
            { "watchexec", "--version" },
            { "watchexec", "--help" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            target = "aarch64-unknown-linux-musl",
            default_version = "2.10.0",
        },
        ["aarch64-macos"] = {
            target = "aarch64-apple-darwin",
            default_version = "2.10.0",
        },
        ["x86_64-linux"] = {
            target = "x86_64-unknown-linux-musl",
            default_version = "2.10.0",
        },
    },
    versions = {
        ["2.10.0"] = {
            digests = {
                ["aarch64-linux"] = "ccf74e143802bb4a173d2c2a0b47e8ea1acea6759639c7f76c0fd0424099b0f7",
                ["aarch64-macos"] = "c04a738dea9c9e622a894063a57dcf2a244af74fc4be783d447385902e5751b3",
                ["x86_64-linux"] = "95e205632a14ba97ed60b5de5079c1ff7234d902c5da8e9e64455d08b7490764",
            },
            trees = {
                ["aarch64-linux"] = "d9c4bb8bcef622b4c28daeacd2f0d86f120363c509168d211d450142fd65512f",
                ["aarch64-macos"] = "ad071b60a590967c48b327c5bc4e80c29b80d7f60d05ebe34884113d9837e60a",
                ["x86_64-linux"] = "aa17892813853dbc2c5152ec9778a0a621483c9bda75c697411501caa0b36586",
            },
        },
        ["2.9.1"] = {
            digests = {
                ["aarch64-linux"] = "c03f68f2e810ffb5fe775779d3fd9f984955872c72cee983b5fe4c8ab2015420",
                ["aarch64-macos"] = "9aeb8297f52d7abb2f65fcd202fe7ea69de59fd1fe9f66352ba38d5dc93e5eb5",
                ["x86_64-linux"] = "6f453d071770f175eae3114a43003b7d339831a72c14cfc35c05a149f07655c3",
            },
            trees = {
                ["aarch64-linux"] = "1070145dc2372364b8ef1787aa7b8a90f2c4a51197543cce0687870a25f96f77",
                ["aarch64-macos"] = "028777c57e687addd2c7809ff95c97bc343e007b6bc473dec4d1da7720dbfc8c",
                ["x86_64-linux"] = "cac1895f3dc516a50ce1221af2edf4929124e32b09f6bbd55425fa36476d9197",
            },
        },
    },
}
