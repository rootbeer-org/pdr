return {
    name = "dprint",
    description = "Format source files with configurable plugins",
    homepage = "https://dprint.dev/",
    recipe_maintainers = { "tale" },
    default_license = "MIT",
    upstream = {
        github = "dprint/dprint",
        repository_id = 192136193,
        tag = "{version}",
    },
    prebuilt = {
        github = "dprint/dprint",
        tag = "{version}",
        asset = "dprint-{target}.zip",
    },
    outputs = {
        bins = { "dprint" },
        checks = {
            { "dprint", "--version" },
            { "dprint", "help" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            target = "aarch64-unknown-linux-musl",
            default_version = "0.66.3",
        },
        ["aarch64-macos"] = {
            target = "aarch64-apple-darwin",
            default_version = "0.66.3",
        },
        ["x86_64-linux"] = {
            target = "x86_64-unknown-linux-musl",
            default_version = "0.66.3",
        },
    },
    versions = {
        ["0.65.0"] = {
            digests = {
                ["aarch64-linux"] = "a427ef844b300d896b3f836706bb77d8df6b77f8f2627103c4a34ded94cf6ae1",
                ["aarch64-macos"] = "5e57a5e75f5d29d1f9dcc10255fccb9815031f4720fe6759643d0ee12cf201f2",
                ["x86_64-linux"] = "61707303f4305891fecffec1f92ec8243b07e9d3ba8a7e81f7543fc77fb0002d",
            },
            trees = {
                ["aarch64-linux"] = "32051e750e37350c98b3730acbf9702ad409bc7a308e04525594631a9a7c9e53",
                ["aarch64-macos"] = "2f8004df18f30be007190adcc6ea27ac7a77191a4380bff52dc2d622f77e658c",
                ["x86_64-linux"] = "c0682d927be9fb4650a689c6c3c56f6594639a091fb8cc35551694b43101c82a",
            },
        },
        ["0.66.3"] = {
            digests = {
                ["aarch64-linux"] = "f6e0c7072a760911851232dc7e1d7b33eed4dd507a4f90892f21eaea05cbeb98",
                ["aarch64-macos"] = "7a02f05da0df1604dafa796bf0ad59dc124d83a47721ccbb6841c9682925e34c",
                ["x86_64-linux"] = "ad0e7135fb82201352437aac13064396cd90e68421c43c2bde57b9d6bb5a9bd8",
            },
            trees = {
                ["aarch64-linux"] = "ea6460fa59992d6e9d486e5830eccd5f9ad6589afc1f25050bd84dce9584a273",
                ["aarch64-macos"] = "c541dc971078a2d978a8655c751592ab94dd4cb3cb04a342ba12a6ef9f8d90d3",
                ["x86_64-linux"] = "8d9f66c429b37d416c4475e044055f797ce2709dd6c68505bc0c1f6bcade9e05",
            },
        },
    },
}
