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
            default_version = "18.28.0",
        },
        ["aarch64-macos"] = {
            target = "aarch64-apple-darwin",
            default_version = "18.28.0",
        },
        ["x86_64-linux"] = {
            target = "x86_64-unknown-linux-musl",
            default_version = "18.28.0",
        },
    },
    versions = {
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
        ["18.28.0"] = {
            digests = {
                ["aarch64-linux"] = "8848770807b2a9916d644ab84353f6f897b00ed5f9607d9c06b00d24d48621ba",
                ["aarch64-macos"] = "5cd735f8522a202249b371707dab09bd78669c557fac6c31360878fe7a861c34",
                ["x86_64-linux"] = "f497f5c9af88c45f2015683330d292939ede572283f86b11bf97102d221e0119",
            },
            trees = {
                ["aarch64-linux"] = "7342f5364d15a7ebd21e5800a7d8aa63f66004f3e3f8a4a2dece36aaaf424892",
                ["aarch64-macos"] = "84fc10b4b08907c2917b3089d3ff45d20ee0c5bc98ae143376b64ba617388cd6",
                ["x86_64-linux"] = "744d28a7e5b7f688a92b4c64dd29a771e8b1d95de77c1fbd2f316869594b8f8a",
            },
        },
    },
}
