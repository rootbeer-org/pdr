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
            default_version = "2.6.7",
        },
        ["aarch64-macos"] = {
            target = "darwin-arm64.zip",
            default_version = "2.6.7",
            prebuilt = {
                github = "anomalyco/opencode",
                tag = "v{version}",
                asset = "opencode-{target}",
            },
        },
        ["x86_64-linux"] = {
            target = "linux-x64-baseline.tar.gz",
            default_version = "2.6.7",
        },
    },
    versions = {
        ["2.6.6"] = {
            digests = {
                ["aarch64-linux"] = "503b9673ef2d38ff0ac9253388b9eb51a239d7d11af2fc8388d9872e0a67bba2",
                ["aarch64-macos"] = "bb743972e90a818371c432e7076646b7fb2872b94c8b3ebd31717de4c636253d",
                ["x86_64-linux"] = "66c939505a2f03124afbe472501be419ab12c41458563ae09932c8bc6aa5072e",
            },
            trees = {
                ["aarch64-linux"] = "1ef0e039472c85a5d72c74a7a1885229ce6ac5187144de5ec7684f203fc8da59",
                ["aarch64-macos"] = "c11214c759673e6f87ed2211e740284c4c38afced8001723a8f0f38f4a0759f1",
                ["x86_64-linux"] = "a0673f7039291172272313b07f830f16575277066c2289f0bfe1738055f382d4",
            },
        },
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
    },
}
