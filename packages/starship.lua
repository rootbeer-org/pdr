return {
    name = "starship",
    description = "Customizable prompt for any shell",
    homepage = "https://starship.rs",
    recipe_maintainers = { "tale" },
    default_license = "ISC",
    upstream = {
        github = "starship/starship",
        repository_id = 178991158,
        tag = "v{version}",
    },
    prebuilt = {
        github = "starship/starship",
        tag = "v{version}",
        asset = "starship-{target}.tar.gz",
    },
    outputs = {
        bins = { "starship" },
        checks = {
            { "starship", "--version" },
            { "starship", "init", "zsh" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            target = "aarch64-unknown-linux-musl",
            default_version = "1.28.1",
        },
        ["aarch64-macos"] = {
            target = "aarch64-apple-darwin",
            default_version = "1.28.1",
        },
        ["x86_64-linux"] = {
            target = "x86_64-unknown-linux-musl",
            default_version = "1.28.1",
        },
    },
    versions = {
        ["1.28.0"] = {
            digests = {
                ["aarch64-linux"] = "d29296faadd11db877086492dca0a3e8bb042ddaf9c3501323102a35ea20a499",
                ["aarch64-macos"] = "216b41285a4e07ba8029ecc3e084f7c695186c274f4ae157d8787de25d93498e",
                ["x86_64-linux"] = "fbb1a6b10f148b0cc7a174601430d0f29b80df2a115f2ab2cfc3b1c744df0e04",
            },
            trees = {
                ["aarch64-linux"] = "7fbd0a0839ab1a0c698e109a63d5d1368e5c97f3b18baf79be865e9ae94bd3a6",
                ["aarch64-macos"] = "d1756216f0bc0a093ea27a5bd87ddbcd09a3401f9c02ce08fdd628f022201a10",
                ["x86_64-linux"] = "600f207e3a220b6615d03f464648786083c251f4e6c09e3b774523a3fea160ff",
            },
        },
        ["1.28.1"] = {
            digests = {
                ["aarch64-linux"] = "d75976c3c9dc52da148657e7615ac04f7aa93ae0c87e5c67cd938e252812bdb4",
                ["aarch64-macos"] = "96fa6d873e164a4a426bdf4189858c6b8ccf7d29375ca2f5b2e6f8082509c8e5",
                ["x86_64-linux"] = "e37c84a07c3ed34da273934c2474380ddac1f1c67a6593051e8a938b04e3e168",
            },
            trees = {
                ["aarch64-linux"] = "bd637b6095d9188b3acaadc70351a7f288e14aa729a85e8feb2058d8c9ca37af",
                ["aarch64-macos"] = "5a2e61df0c59b48c2adb8c4ddc5abc2fed9c3d92eee0c5bd3befaf22e33129e9",
                ["x86_64-linux"] = "c15495e6f08564a168079c09dbfd5184cc93df29fea05a4b3edfc0ec376a4c70",
            },
        },
    },
}
