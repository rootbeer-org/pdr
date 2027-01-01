return {
    name = "xh",
    description = "Send HTTP requests from the terminal",
    homepage = "https://github.com/ducaale/xh",
    recipe_maintainers = { "tale" },
    default_license = "MIT",
    upstream = {
        github = "ducaale/xh",
        repository_id = 294521053,
        tag = "v{version}",
    },
    prebuilt = {
        github = "ducaale/xh",
        tag = "v{version}",
        asset = "xh-{tag}-{target}.tar.gz",
    },
    outputs = {
        bins = { "xh" },
        checks = {
            { "xh", "--version" },
            { "xh", "--offline", "--verify=no", "GET", "https://example.com" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            target = "aarch64-unknown-linux-musl",
            default_version = "0.26.4",
        },
        ["aarch64-macos"] = {
            target = "aarch64-apple-darwin",
            default_version = "0.26.4",
        },
        ["x86_64-linux"] = {
            target = "x86_64-unknown-linux-musl",
            default_version = "0.26.4",
        },
    },
    versions = {
        ["0.26.3"] = {
            digests = {
                ["aarch64-linux"] = "a45d8cb6c234c6850f9fc2395fc3544ab7691fb511237f00179aedba1bcd525e",
                ["aarch64-macos"] = "50d61bd755942752b054297a1612ec191654f137f8939673cda83c686cb5b0f2",
                ["x86_64-linux"] = "cbbf53bd76007d57d95e4bed8ba7fb3b7fcec22af4bdfc1ff119cd5de351e74f",
            },
        },
        ["0.26.4"] = {
            digests = {
                ["aarch64-linux"] = "e6f00c36412c53e41d066a334751b62ff74a63801ca0afa451423d52e4e2dd01",
                ["aarch64-macos"] = "1547ec794126a1a81f17eeb3210026a4f01c31c1605cd180b0c6964568869d68",
                ["x86_64-linux"] = "9c5a7e80b07585c74a4447f6729946c14cabcc23acdcf7106ca305e812b56bc9",
            },
            trees = {
                ["aarch64-linux"] = "671308c14e13710d5955e38ab2e2276b2de67977fd6b4e20afd1eed3f2bf7d67",
                ["aarch64-macos"] = "f52f157d1486f2418c114c66ad5b2c8e6d30dd0cfe5dc16228c53fac727d6cb0",
                ["x86_64-linux"] = "2a93869f9ca740ddf41c05901b497082706b7ec1c74909572aaf4610ef81a34b",
            },
        },
    },
}
