return {
    name = "pnpm",
    description = "Node.js package manager with a shared content-addressed store",
    homepage = "https://pnpm.io",
    recipe_maintainers = { "tale" },
    default_license = "MIT",
    upstream = {
        github = "pnpm/pnpm",
        repository_id = 50565430,
        tag = "v{version}",
    },
    prebuilt = {
        github = "pnpm/pnpm",
        tag = "v{version}",
        asset = "pnpm-{target}.tar.gz",
    },
    outputs = {
        bins = { "pnpm" },
        checks = {
            { "pnpm", "--version" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            target = "linux-arm64",
            default_version = "12.30.1",
        },
        ["aarch64-macos"] = {
            target = "darwin-arm64",
            default_version = "12.30.1",
        },
        ["x86_64-linux"] = {
            target = "linux-x64",
            default_version = "12.30.1",
        },
    },
    versions = {
        ["12.29.0"] = {
            digests = {
                ["aarch64-linux"] = "62da1af9a1f23233c9871b5501cfc5ba380d985f9e584018871314d7359780e2",
                ["aarch64-macos"] = "4718bb2908ac21ceab16abc4d9d075d9ef4c4998982e95b334846f9386381a52",
                ["x86_64-linux"] = "a53b536f534d100d1b1d7e7409495910bd52b2014a73156ae1dd463db8b61eaf",
            },
            trees = {
                ["aarch64-linux"] = "c94921e47e8b6f0519bd89fca7864bd2d33541a4a761e4c53f54c5810ad18648",
                ["aarch64-macos"] = "aad034c99363e6a7fe161bd886e149dd2dfaf8536e4d1dc72385eafa6509cb4b",
                ["x86_64-linux"] = "3623a2622eae56b33a64dc3c6e1038fa4601932778d7ede78ae7db365dc320cc",
            },
        },
        ["12.30.1"] = {
            digests = {
                ["aarch64-linux"] = "678a1e17b3c7e2c47222b6b0c64e461bac9aa5a392c093fe86842591a9c48322",
                ["aarch64-macos"] = "b122680cd2a0c6278567d03318348d4bc7236f59d51b4e875ee433386a6df747",
                ["x86_64-linux"] = "49bb526fbc273538be733746d044ac016f20b12c74bf57dd35f5296c433ca2c2",
            },
            trees = {
                ["aarch64-linux"] = "37943a9c961e92a86d8590e0713de6842f02261bb774c3bf5df053e36f57da2b",
                ["aarch64-macos"] = "a189d70790a5fcfb7f262f6ac30050d89448dfed687e18d5977a664322664f89",
                ["x86_64-linux"] = "a6b95fc3fb165af15bcddd01417d6a79d6b55aaf2be63410a6e09844426efa13",
            },
        },
    },
}
