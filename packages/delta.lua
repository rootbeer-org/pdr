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
            default_version = "0.23.0",
        },
        ["aarch64-macos"] = {
            target = "aarch64-apple-darwin",
            default_version = "0.23.0",
        },
        ["x86_64-linux"] = {
            target = "x86_64-unknown-linux-musl",
            default_version = "0.23.0",
        },
    },
    versions = {
        ["0.21.2"] = {
            digests = {
                ["aarch64-linux"] = "36dca3ddb293d2fa635aa2bf9c53c0ba2d38dcd749290d81c6685974cf3799c4",
                ["aarch64-macos"] = "ac78b8953c5087852437bfa0abfcc7908db1f7a7b7ab0e39e114a9454bb335a4",
                ["x86_64-linux"] = "d4c55c9b9991c308cad84412e8a8afdc990779e4dd021f6ebb277a4249719b9f",
            },
        },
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
    },
}
