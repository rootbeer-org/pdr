return {
    name = "uv",
    description = "Manage Python projects, tools, and environments",
    homepage = "https://docs.astral.sh/uv/",
    recipe_maintainers = { "tale" },
    default_license = "MIT OR Apache-2.0",
    upstream = {
        github = "astral-sh/uv",
        repository_id = 699532645,
        tag = "{version}",
    },
    prebuilt = {
        github = "astral-sh/uv",
        tag = "{version}",
        asset = "uv-{target}.tar.gz",
    },
    outputs = {
        bins = { "uv", "uvx" },
        checks = {
            { "uv", "--version" },
            { "uvx", "--version" },
            { "uv", "python", "list", "--only-installed", "--offline" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            target = "aarch64-unknown-linux-musl",
            default_version = "0.13.15",
        },
        ["aarch64-macos"] = {
            target = "aarch64-apple-darwin",
            default_version = "0.13.15",
        },
        ["x86_64-linux"] = {
            target = "x86_64-unknown-linux-musl",
            default_version = "0.13.15",
        },
    },
    versions = {
        ["0.13.15"] = {
            digests = {
                ["aarch64-linux"] = "eab6756903bfbaf27015064efa62cf673666824af90cae099f5ba309005fd133",
                ["aarch64-macos"] = "fd5de59c5e2bb987ee79ecfc4176973a0ad0befa8a8833e2dbf09a17678a6c21",
                ["x86_64-linux"] = "9312d81a64fc84137f4dadcd7159dbe5d646abb5d1d409a7f3c5a3ba2f6eed3b",
            },
            trees = {
                ["aarch64-linux"] = "554761311082867db4714c93c03c52cd2c5d954864758ab523a7c7508d4527ac",
                ["aarch64-macos"] = "2b7830501b56e5bf8fd80bb3959bda5ec98d65869da623c1ddc51d790146b016",
                ["x86_64-linux"] = "983383c57ccf6455eeb3c2bc8715a855e38bafcf63486447c94e7200a26c52c5",
            },
        },
        ["0.13.9"] = {
            digests = {
                ["aarch64-linux"] = "37fbb7c5bc66cf99c12aa881949d216181e201dec449772c4329e56487d61179",
                ["aarch64-macos"] = "5aeca67f2283f75235de40d0bd9c0a5bbc5fce23b6d48b3bf9fa1b2db08382ca",
                ["x86_64-linux"] = "58ccf5f1792b8a5a88d01bc910ea131a8b3db4a319a17ad5fad75e0845a3e271",
            },
        },
    },
}
