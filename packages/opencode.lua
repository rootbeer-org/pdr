return {
    name = "opencode",
    description = "AI coding agent for the terminal",
    homepage = "https://opencode.ai",
    recipe_maintainers = { "tale" },
    default_license = "MIT",
    upstream = {
        github = "anomalyco/opencode",
        repository_id = 975734319,
        tag = "v{version}",
    },
    prebuilt = {
        github = "anomalyco/opencode",
        tag = "v{version}",
        asset = "opencode-{target}",
    },
    outputs = {
        bins = { "opencode" },
        checks = {
            { "opencode", "--version" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            target = "linux-arm64.tar.gz",
            default_version = "2.7.0",
        },
        ["aarch64-macos"] = {
            target = "darwin-arm64.zip",
            default_version = "2.7.0",
            prebuilt = {
                github = "anomalyco/opencode",
                tag = "v{version}",
                asset = "opencode-{target}",
            },
        },
        ["x86_64-linux"] = {
            target = "linux-x64-baseline.tar.gz",
            default_version = "2.7.0",
        },
    },
    versions = {
        ["2.6.7"] = {
            digests = {
                ["aarch64-linux"] = "0dfa90d9c80b232d017b6d14432306e47ed491eb9e99efdf2a8c2b4e261ee184",
                ["aarch64-macos"] = "d9e33dc8611784f98bfdf290a43fa3cd08c6c3da81e241bea583fe09c728ce51",
                ["x86_64-linux"] = "528ca8f31e1260ac12e3a1898227637fec5254fd0286f0b56dbe740b8ba87217",
            },
            trees = {
                ["aarch64-linux"] = "ed8278c2027af953aab3e831b1b9d277f110569ed761618644ebd027f012eb40",
                ["aarch64-macos"] = "462cb7037c825d2c12762dd4c7e1f69dd0e47a6a20057490f173aa127b40c635",
                ["x86_64-linux"] = "b4b6773cadba60bb492f3bafaea12b6e22226ae49b641ab974a1bc324869f7dc",
            },
        },
        ["2.7.0"] = {
            digests = {
                ["aarch64-linux"] = "15ed34ebf68256a86b808ccbd99d32e9ab654186487c06d8199acb662edb498a",
                ["aarch64-macos"] = "241b846a3008c6b5ca091f50d9cedcfcebd21b298d51e9b83c451bb2821a055c",
                ["x86_64-linux"] = "da3079ad0a80fa2c4c751ac5a14e1d6f7877f2529cbc417a039fe563e7171c60",
            },
            trees = {
                ["aarch64-linux"] = "1007c6aac2bf9c4f5223a373854d98cc3ef15c0417bc9bab360c7153094c1fb0",
                ["aarch64-macos"] = "d869b483a5d38791741cf927d92eefd9d43be08071199e69cf9643fbbeb496dc",
                ["x86_64-linux"] = "3cead5880dcce40ce5b2a0b608fcaf12b8d67b1303851f73c554feb83838ddb5",
            },
        },
    },
}
