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
            default_version = "0.24.0",
        },
        ["aarch64-macos"] = {
            target = "aarch64-apple-darwin",
            default_version = "0.24.0",
        },
        ["x86_64-linux"] = {
            target = "x86_64-unknown-linux-musl",
            default_version = "0.24.0",
        },
    },
    versions = {
        ["0.23.0"] = {
            digests = {
                ["aarch64-linux"] = "372f3247b8a53201f254a914afebf168e56428d2bb4a2066c6cdf917c6a2ba21",
                ["aarch64-macos"] = "59d7c09bf77d0e7c16de6a763401192a0fb21d72f76d037caa75493fbbfa751e",
                ["x86_64-linux"] = "1472cad04c27ef25e986a04bdec77f8eb0c2ba3b1a8c9c0a5ac5440e2a10c17a",
            },
            trees = {
                ["aarch64-linux"] = "45dee13cca883a23453287d59e04fa83451f2cd5c3fe1622895a94d8c0d90341",
                ["aarch64-macos"] = "cb864c4cccac423f247a4cbe6782535ce84566c8f072852e6546e38cd5c9600d",
                ["x86_64-linux"] = "373afc174c866f6c123a40f7c05619e307c769f29e09fc8efdd3327a4f3a9d5c",
            },
        },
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
    },
}
