return {
    name = "delta",
    aliases = { "git-delta" },
    description = "View git and diff output with syntax highlighting",
    homepage = "https://dandavison.github.io/delta/",
    recipe_maintainers = { "tale" },
    default_license = "MIT",
    upstream = {
        github = "dandavison/delta",
        repository_id = 193526915,
        tag = "{version}",
    },
    prebuilt = {
        github = "dandavison/delta",
        tag = "{version}",
        asset = "delta-{tag}-{target}.tar.gz",
    },
    outputs = {
        bins = { "delta" },
        checks = {
            { "delta", "--version" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            target = "aarch64-unknown-linux-gnu",
            default_version = "0.25.0",
        },
        ["aarch64-macos"] = {
            target = "aarch64-apple-darwin",
            default_version = "0.25.0",
        },
        ["x86_64-linux"] = {
            target = "x86_64-unknown-linux-musl",
            default_version = "0.25.0",
        },
    },
    versions = {
        ["0.24.0"] = {
            digests = {
                ["aarch64-linux"] = "99ee3d12dc6fb5d3c13b6ffbef4f7f877dc98d3479e702afb82c5bf75c9ff736",
                ["aarch64-macos"] = "c4ac5063c095bcd7981a217464db6a4204ebbf64a3363fb8f2d7b295e4e659ad",
                ["x86_64-linux"] = "8f5ad5abdb78a5989ec57c3bfe242df13215815944ccdc43e71a0be3655a5b58",
            },
            trees = {
                ["aarch64-linux"] = "e661e5b394f12f8c0f11217fca4b6e7863591f355402acaf960e9e64e353f299",
                ["aarch64-macos"] = "7c3409e777f784c5d2dabd787a709735d92a19261db99092233805b7a4abc21f",
                ["x86_64-linux"] = "5c634620b18d5a53f97fa95be12c5fc9b141b1a9e6bbed8c270184c2f702b15d",
            },
        },
        ["0.25.0"] = {
            digests = {
                ["aarch64-linux"] = "116f1fc17f8eb68a41c2fb80222b6a5ff6c864403b224b7da71eb98264df6db8",
                ["aarch64-macos"] = "a18a04a2f09b20851e56b51c7ef85aafe47a241fdd223b9e1936f3ba3f17d35d",
                ["x86_64-linux"] = "40a419159a6edcc8f8e23cdb68c7cbc6bb3648410e3d0261f680894ce57e9960",
            },
            trees = {
                ["aarch64-linux"] = "ea0e7dce5c4baacd027ed5e3171d212935d3615bffb0b6e17d3ed4b189bcc066",
                ["aarch64-macos"] = "c7def88661a32b6ee562804f7518ee133a0eb703be895e17f7d2bb9169a3bf0f",
                ["x86_64-linux"] = "fc49b03623d4f12399173705a72a4639de5be45af7c8030410daa2a909a6a95a",
            },
        },
    },
}
