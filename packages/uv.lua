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
            default_version = "0.13.16",
        },
        ["aarch64-macos"] = {
            target = "aarch64-apple-darwin",
            default_version = "0.13.16",
        },
        ["x86_64-linux"] = {
            target = "x86_64-unknown-linux-musl",
            default_version = "0.13.16",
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
        ["0.13.16"] = {
            digests = {
                ["aarch64-linux"] = "c77507dc9736990c165d85d770dd71429145adbca18e26e08a0576d095521511",
                ["aarch64-macos"] = "6705a3fdf9d789910aeb02bcd0b5aa865c62e7a524c5ef997599f263d98ec94c",
                ["x86_64-linux"] = "c8fea3319e17287db480499fc84d24047001f5d556415e119101efefa16b1121",
            },
            trees = {
                ["aarch64-linux"] = "21f2701f551618c4d42f552002a52765a4ae70aad608ee63560bab003ee138f3",
                ["aarch64-macos"] = "b01422f6267b390e1d5c54ee01559a7c587676b62f80f6a0972bc6ef25c4f30e",
                ["x86_64-linux"] = "006d08380b505264510365822bdcc29ec70db4b2d416fd927348a3808f19cab0",
            },
        },
    },
}
