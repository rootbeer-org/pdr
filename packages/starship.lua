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
            default_version = "1.28.0",
        },
        ["aarch64-macos"] = {
            target = "aarch64-apple-darwin",
            default_version = "1.28.0",
        },
        ["x86_64-linux"] = {
            target = "x86_64-unknown-linux-musl",
            default_version = "1.28.0",
        },
    },
    versions = {
        ["1.27.0"] = {
            digests = {
                ["aarch64-linux"] = "341f5cbf24699fa0b27ec88965ad25f862ea09e15d35a543fd6ffdff1d2aa00d",
                ["aarch64-macos"] = "5362da8cb2928f98f3ce0ffda697cf0f8de70081db000dae316d6d3a404f6cf0",
                ["x86_64-linux"] = "10c8eb4cb3b761d9bf59ea828444c2dab36c900b7d69a69e08814b286969df89",
            },
        },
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
    },
}
