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
            default_version = "2.6.6",
        },
        ["aarch64-macos"] = {
            target = "darwin-arm64.zip",
            default_version = "2.6.6",
            prebuilt = {
                github = "anomalyco/opencode",
                tag = "v{version}",
                asset = "opencode-{target}",
            },
        },
        ["x86_64-linux"] = {
            target = "linux-x64-baseline.tar.gz",
            default_version = "2.6.6",
        },
    },
    versions = {
        ["2.6.4"] = {
            digests = {
                ["aarch64-linux"] = "14416c34a8b777a9f4f1631eb17b6c4d075c0c7b9a715d45eb7782217437af19",
                ["aarch64-macos"] = "48cf893a28a3df18c03a541a2174dfe35fd0cdb316ceb841544500bcfaafc197",
                ["x86_64-linux"] = "df2551f1e95cb7f2a2582643303693faf09d0cda16689d5f9f7b1ff380bdd170",
            },
            trees = {
                ["aarch64-linux"] = "ac24ed6146e33626f7bea6bc23dcb4f4506ad674794b3629dccbca0305948eac",
                ["aarch64-macos"] = "1a740205023e3ff705836e80c44c2fc2f189da192a8e55a1c82fab1a4e66484d",
                ["x86_64-linux"] = "f528715ba6d5c06a43a11483a399ef7be20e6c29725eacbdc69b07268faad5d7",
            },
        },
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
    },
}
