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
            default_version = "2.9.1",
        },
        ["aarch64-macos"] = {
            target = "aarch64-apple-darwin",
            default_version = "2.9.1",
        },
        ["x86_64-linux"] = {
            target = "x86_64-unknown-linux-musl",
            default_version = "2.9.1",
        },
    },
    versions = {
        ["2.8.0"] = {
            digests = {
                ["aarch64-linux"] = "3961878b21e3c1729279322f4007dd5bbf0032110fbcb5e7b983946a9ceb3bf6",
                ["aarch64-macos"] = "8da8bdbfb8568138616a082c05a87224e08d5cb2994feb956426291cf0c6fe10",
                ["x86_64-linux"] = "35ea667cbe4bc96c23ba2a1f46c94c46bc385b67165e3bf621c0e7e4959aa99b",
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
