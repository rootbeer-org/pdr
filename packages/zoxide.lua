return {
    name = "zoxide",
    description = "Navigate frequently used directories",
    homepage = "https://github.com/ajeetdsouza/zoxide",
    recipe_maintainers = { "tale" },
    default_license = "MIT",
    upstream = {
        github = "ajeetdsouza/zoxide",
        repository_id = 245166720,
        tag = "v{version}",
    },
    prebuilt = {
        github = "ajeetdsouza/zoxide",
        tag = "v{version}",
        asset = "zoxide-{version}-{target}.tar.gz",
    },
    outputs = {
        bins = { "zoxide" },
        checks = {
            { "zoxide", "--version" },
            { "zoxide", "init", "zsh" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            target = "aarch64-unknown-linux-musl",
            default_version = "0.11.0",
        },
        ["aarch64-macos"] = {
            target = "aarch64-apple-darwin",
            default_version = "0.11.0",
        },
        ["x86_64-linux"] = {
            target = "x86_64-unknown-linux-musl",
            default_version = "0.11.0",
        },
    },
    versions = {
        ["0.10.0"] = {
            digests = {
                ["aarch64-linux"] = "f1f16c5d6298d63dee467eedea1cdcd8490e43e493bea43acd416dc9033ef641",
                ["aarch64-macos"] = "b55ae6f2f5f23d0a6ccb3bd4eeb2af9c7e0a6556e5255c82100e40305129bbb0",
                ["x86_64-linux"] = "2d93385b99f3e82cf2701609a1bffcad863fbeb75aa3fe7eb6be4d29be68b1ae",
            },
            revision = 2,
        },
        ["0.11.0"] = {
            digests = {
                ["aarch64-linux"] = "e45793bd38b9ef8aedfda080180a8e34a34ff09a66b0c01f4c610d7ef0ee1bf5",
                ["aarch64-macos"] = "9839424d03dd917b1042f5a2382d23f8681d190542a3983c81a653265db3b1a8",
                ["x86_64-linux"] = "566b8401ac2bf1bb8e3c7f823fc7061624b86ad330862ba99bcebd478dce19b0",
            },
            trees = {
                ["aarch64-linux"] = "95dfbdc218cc8812841554251617c2fea8c00c6efda14de15b49b1163ff67375",
                ["aarch64-macos"] = "5b4bdebe2161a99ea1d5e0830279dd44d2ca02a1282947197199b43226c40b1d",
                ["x86_64-linux"] = "6cf04693a31ae7edb2594cf975ae4118af55f81781e458b0f630b02f771b1274",
            },
        },
    },
}
