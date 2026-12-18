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
            default_version = "2.6.4",
        },
        ["aarch64-macos"] = {
            target = "darwin-arm64.zip",
            default_version = "2.6.4",
            prebuilt = {
                github = "anomalyco/opencode",
                tag = "v{version}",
                asset = "opencode-{target}",
            },
        },
        ["x86_64-linux"] = {
            target = "linux-x64-baseline.tar.gz",
            default_version = "2.6.4",
        },
    },
    versions = {
        ["2.6.1"] = {
            digests = {
                ["aarch64-linux"] = "cbd33246b6e4766fc9f0fc6eae5617fbe9dc926aac841d6e6c1090ad4f8925b1",
                ["aarch64-macos"] = "9e7a7088b10584442031523d6881a105f9b8cf290ff2dab3bb1f28ee1876c7b9",
                ["x86_64-linux"] = "90802c57ae6c1aab322744314812c9ca4c9aee5ea994d3f79d55d48036e5ea02",
            },
            trees = {
                ["aarch64-linux"] = "bfa7d0f2be36d15ff6963c8a508244616daa3d431a1bebc2c858d29890e7d219",
                ["aarch64-macos"] = "7e154c5bb034170a54b2f12f0c1ad1324186eedc2df3abb9d9b74801a23c7a9c",
                ["x86_64-linux"] = "77a048aa8cb3a03888cc731621c60ec7cb4a60828fbb15acfcfbbc72d83b7f27",
            },
        },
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
    },
}
