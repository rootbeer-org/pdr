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
            default_version = "18.29.0",
        },
        ["aarch64-macos"] = {
            target = "aarch64-apple-darwin",
            default_version = "18.29.0",
        },
        ["x86_64-linux"] = {
            target = "x86_64-unknown-linux-musl",
            default_version = "18.29.0",
        },
    },
    versions = {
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
        ["18.29.0"] = {
            digests = {
                ["aarch64-linux"] = "1bd68ef35b39188d004664b5a66227f7fe2c73b599fdf5b4dfca0589fccd7b3c",
                ["aarch64-macos"] = "229223e86a7fa265c168e644a17452a63c56aaad5bed6682ed47e43aaa595ffd",
                ["x86_64-linux"] = "69b19c4b4eed11dcea413d1b43364cb0b31b649b9fc82ebd16d55b1f7e03eb74",
            },
            trees = {
                ["aarch64-linux"] = "9e77bfb8400964d261406eb7caee0037083850caad07521ffc49e0a045c743e0",
                ["aarch64-macos"] = "6611b3cce295ebf9fb728997cf42d480e3deecc360ff0f3e03bb9512e2fa864a",
                ["x86_64-linux"] = "51531c004eb72ad305e90ed48a2445f4ca3092aefbbea1028b3b08ac7e4bd296",
            },
        },
    },
}
