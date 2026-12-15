return {
    name = "tree-sitter",
    aliases = { "tree-sitter-cli" },
    description = "Generate parsers and inspect syntax trees",
    homepage = "https://tree-sitter.github.io/tree-sitter/",
    recipe_maintainers = { "tale" },
    default_license = "MIT",
    upstream = {
        github = "tree-sitter/tree-sitter",
        repository_id = 14164618,
        tag = "v{version}",
    },
    prebuilt = {
        github = "tree-sitter/tree-sitter",
        tag = "v{version}",
        asset = "tree-sitter-cli-{target}.zip",
    },
    outputs = {
        bins = { "tree-sitter" },
        checks = {
            { "tree-sitter", "--version" },
            { "tree-sitter", "query", "--help" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            target = "linux-arm64",
            default_version = "0.27.3",
        },
        ["aarch64-macos"] = {
            target = "macos-arm64",
            default_version = "0.27.3",
        },
        ["x86_64-linux"] = {
            target = "linux-x64",
            default_version = "0.27.3",
        },
    },
    versions = {
        ["0.27.2"] = {
            digests = {
                ["aarch64-linux"] = "4598875d129dfef384b3d78da329b766f151c2f827404fb5f3363a135935d0d3",
                ["aarch64-macos"] = "2f5645377a5f99ce0b019a316a9a2f17457a53d6f494eff437433db69b6fc363",
                ["x86_64-linux"] = "b4233ecc4f0e648d6d8ccc4bac96c00c712ca1a5eb1e0ca7197d29b750bffa6d",
            },
            trees = {
                ["aarch64-linux"] = "e75cb95773bdbf674992ac46e3ca2ad70653349ab364577e9842c24e3efb27da",
                ["aarch64-macos"] = "cc3089c70ec949c9ad9227c22244c3c137568ededbaa09fea4e0bac2558206a6",
                ["x86_64-linux"] = "9b699a6d1faaeb6f9113793ad6ae1b7f58c5d78826fe72ebf44472713916e2b4",
            },
        },
        ["0.27.3"] = {
            digests = {
                ["aarch64-linux"] = "9dae6d93f89b8b436dc117e87b5cc45fbbb425b2188c24b0e70df369eebecc3b",
                ["aarch64-macos"] = "981eac97d0855bf95dec20bcd454537c015a96399efb057072e49c6e939d2212",
                ["x86_64-linux"] = "89ec9033f64b5880b46a15b3cc00c4683ac08f649315b79c88c43a3c65a374d2",
            },
            trees = {
                ["aarch64-linux"] = "e994a5b639c5b96f7f50bec9a485c5363ba7331291e5c45327e216fd8223098c",
                ["aarch64-macos"] = "f5099d6a776f1c7247c93582a49d77737584e95b6db6029a86f46e8280d3e415",
                ["x86_64-linux"] = "7ea0c8f63e5cd7a7918b75bd15ff30298458b63c024572e05f214f10762775b8",
            },
        },
    },
}
