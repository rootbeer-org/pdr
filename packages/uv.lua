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
            default_version = "0.13.17",
        },
        ["aarch64-macos"] = {
            target = "aarch64-apple-darwin",
            default_version = "0.13.17",
        },
        ["x86_64-linux"] = {
            target = "x86_64-unknown-linux-musl",
            default_version = "0.13.17",
        },
    },
    versions = {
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
        ["0.13.17"] = {
            digests = {
                ["aarch64-linux"] = "3dbbf7b37a9d0af4522ac710a56b76217ee99679f4aded4b1ceb6f72ee37d825",
                ["aarch64-macos"] = "12d7e5283a4107716389940d8b7b9eff3e5e8152edf3cf51b26d3a7b6736b4ab",
                ["x86_64-linux"] = "fc144c577172cbfa374cba6d7c5495007e9d176cc8eea57b028797e8cce817d5",
            },
            trees = {
                ["aarch64-linux"] = "579e01071b3ee9a2b44143bed7b560e6fdb93236e570468c22860fa511f83370",
                ["aarch64-macos"] = "18a2da8e0eef21644e38517d928f381949bdd703c207599dd5d160f9bc135da4",
                ["x86_64-linux"] = "86a520db1698f86407221b0e7aca67ed691e578c853470eb54e374929a57f470",
            },
        },
    },
}
