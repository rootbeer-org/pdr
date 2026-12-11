return {
    name = "atuin",
    description = "Search and sync shell history",
    homepage = "https://atuin.sh/",
    recipe_maintainers = { "tale" },
    default_license = "MIT",
    upstream = {
        github = "atuinsh/atuin",
        repository_id = 301244405,
        tag = "v{version}",
    },
    prebuilt = {
        github = "atuinsh/atuin",
        tag = "v{version}",
        asset = "atuin-{target}.tar.gz",
    },
    outputs = {
        bins = { "atuin" },
        checks = {
            { "atuin", "--version" },
            { "atuin", "--help" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            target = "aarch64-unknown-linux-musl",
            default_version = "18.27.0",
        },
        ["aarch64-macos"] = {
            target = "aarch64-apple-darwin",
            default_version = "18.27.0",
        },
        ["x86_64-linux"] = {
            target = "x86_64-unknown-linux-musl",
            default_version = "18.27.0",
        },
    },
    versions = {
        ["18.25.1"] = {
            digests = {
                ["aarch64-linux"] = "a76aff915be408f15eca033dfbd555bb8d1237e83b09562f7481636f7894555f",
                ["aarch64-macos"] = "c2d94ae74da55c644de08ce3eedb0abd5f4a32340f3e9b8e2dade29764ac524c",
                ["x86_64-linux"] = "f2bc97588d5aa91f49b992298544e13776df044cb4baf606875c7cc8444e9e00",
            },
        },
        ["18.27.0"] = {
            digests = {
                ["aarch64-linux"] = "7c695a8371f22e1093cdc8133d8cc06bfb1b099192ba0ea1b006aa4ac11715ff",
                ["aarch64-macos"] = "a408a3fb974ef52e145bb849f839e6d77c5aa66ffea929f4248a9f382d508abe",
                ["x86_64-linux"] = "c6405dd5d6b55b457d158b50f35e8746a731af9b61d1878e340ad43dc5835463",
            },
            trees = {
                ["aarch64-linux"] = "ac4d30f292331fef56abf1dcf761638977ff5fe2681191bf54f7276eed70bbfd",
                ["aarch64-macos"] = "1614cff3fa27dfa52181480d063e185bd929018e76c680f721b5bfbeb2471611",
                ["x86_64-linux"] = "41757869dd5ecb494b318a4c2d66989031454a9aebe2ab7ac03b2caa25fcc82a",
            },
        },
    },
}
