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
            default_version = "2.5.1",
        },
        ["aarch64-macos"] = {
            target = "darwin-arm64.zip",
            default_version = "2.5.1",
            prebuilt = {
                github = "anomalyco/opencode",
                tag = "v{version}",
                asset = "opencode-{target}",
            },
        },
        ["x86_64-linux"] = {
            target = "linux-x64-baseline.tar.gz",
            default_version = "2.5.1",
        },
    },
    versions = {
        ["2.3.2"] = {
            digests = {
                ["aarch64-linux"] = "9d10185acdb72336e086e699ca363a6065f410fd3c1caed0dc8046e95ac06ccb",
                ["aarch64-macos"] = "31ab5a06a29edc7e49b895f35c2b64ebfe7c7f0437b0f2581b006efcd79fee1a",
                ["x86_64-linux"] = "563b5d663637226b6e3bb4bb6803281bc39b0d2cd88db06d674b6420aab009b0",
            },
            trees = {
                ["aarch64-linux"] = "c4341811954a49db4e341aa25345abdc06d6133ef2a5ea2f8fdb69f66b6e5dd3",
                ["aarch64-macos"] = "0c0746d601a52ee83974abed94ba0e05146c22ae6448e1cd851f1bedc0fcc120",
                ["x86_64-linux"] = "ad4aff9eea7f0ad3ba443583b2329e5e2152145da55f3d3fdafc344a64bac1ce",
            },
        },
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
    },
}
