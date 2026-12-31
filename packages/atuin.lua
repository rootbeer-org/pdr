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
            default_version = "18.30.1",
        },
        ["aarch64-macos"] = {
            target = "aarch64-apple-darwin",
            default_version = "18.30.1",
        },
        ["x86_64-linux"] = {
            target = "x86_64-unknown-linux-musl",
            default_version = "18.30.1",
        },
    },
    versions = {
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
        ["18.30.1"] = {
            digests = {
                ["aarch64-linux"] = "b209c8802e187537c062417b4c6c6b7dd7a58b9542e605835379df687b4c4600",
                ["aarch64-macos"] = "b551aa79827cde6935feebc3b55d57a9b71dabd472f128685d8065899f7a5088",
                ["x86_64-linux"] = "1862036655b3aa6d36089a007972654a07033546036a7e9a3f8f2eabf9b6fce8",
            },
            trees = {
                ["aarch64-linux"] = "9ea2d54f51ce72d1880ee94f36c193468a20cadd2568db7bca743c4f7e93d860",
                ["aarch64-macos"] = "2f4bcfb3a5a62ce2d2e20ebfab76eb8c70835873e28898af9049e4995dc56741",
                ["x86_64-linux"] = "49790c459fab15ddd21ba3f7cfbc19ed6194184d99502a86214b08852d038496",
            },
        },
    },
}
