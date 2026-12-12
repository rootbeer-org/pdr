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
            default_version = "12.29.0",
        },
        ["aarch64-macos"] = {
            target = "darwin-arm64",
            default_version = "12.29.0",
        },
        ["x86_64-linux"] = {
            target = "linux-x64",
            default_version = "12.29.0",
        },
    },
    versions = {
        ["12.23.0"] = {
            digests = {
                ["aarch64-linux"] = "dd03f7616625ff8f13d952f641f0864a2300d73d0a751a682737615bd9f9a7a2",
                ["aarch64-macos"] = "52bb314bf0d48928fc15126ccce42aa199275e29018bef112a04ae8acdcaaf14",
                ["x86_64-linux"] = "b515e29f2ac1adc0fbe63173414a6682827baff24f17e7ad3476821bdef236ac",
            },
        },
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
    },
}
