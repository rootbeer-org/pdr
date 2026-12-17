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
            default_version = "2.6.1",
        },
        ["aarch64-macos"] = {
            target = "darwin-arm64.zip",
            default_version = "2.6.1",
            prebuilt = {
                github = "anomalyco/opencode",
                tag = "v{version}",
                asset = "opencode-{target}",
            },
        },
        ["x86_64-linux"] = {
            target = "linux-x64-baseline.tar.gz",
            default_version = "2.6.1",
        },
    },
    versions = {
        ["2.5.1"] = {
            digests = {
                ["aarch64-linux"] = "6afc1b953127381518082622e338aec53d4f11f4840d99c3123e3b8845f23372",
                ["aarch64-macos"] = "f24bb17c7176a9064827b5098d953583aed4df89b01432ae99abfe3e6068e5ca",
                ["x86_64-linux"] = "44fb9fb3de611c98ea42a1f5b5fc016952044f69afafd392b86f867b64291def",
            },
            trees = {
                ["aarch64-linux"] = "580da30206e36f7b2634a04bbd977f00234d75c8926b72d491279f33d2ccb16f",
                ["aarch64-macos"] = "9481f26a8d0663ff2e4653dba05f04cbee2a75f9f6e86193daf202cf072798e7",
                ["x86_64-linux"] = "67fee7ea52f19a52d78fa0f346839c886407673b7fd0117c2a2b69c9acd42ddd",
            },
        },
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
    },
}
