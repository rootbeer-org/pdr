return {
    name = "fastfetch",
    description = "Display system information",
    homepage = "https://github.com/fastfetch-cli/fastfetch",
    recipe_maintainers = { "tale" },
    default_license = "MIT",
    upstream = {
        github = "fastfetch-cli/fastfetch",
        repository_id = 340181518,
        tag = "{version}",
    },
    prebuilt = {
        github = "fastfetch-cli/fastfetch",
        tag = "{version}",
        asset = "fastfetch-{target}.tar.gz",
    },
    outputs = {
        bins = { "fastfetch" },
        checks = {
            { "fastfetch", "--version" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            target = "linux-aarch64",
            default_version = "2.73.1",
        },
        ["aarch64-macos"] = {
            target = "macos-aarch64",
            default_version = "2.69.0",
        },
        ["x86_64-linux"] = {
            target = "linux-amd64",
            default_version = "2.73.1",
        },
    },
    versions = {
        ["2.69.0"] = {
            digests = {
                ["aarch64-linux"] = "843a0d4e3d604efc7cce18df1efcc09b00a1960cfea9949118b50bf999694027",
                ["aarch64-macos"] = "3901a90b11f1823a00fea6f3c3c877e7f336465e9d9facc98fd6b8803e8fac7e",
                ["x86_64-linux"] = "9fe880a34de3fec88e57a69230c02fd7be0846db3f3ea9f88f2b74489a79ff55",
            },
        },
        ["2.73.0"] = {
            digests = {
                ["aarch64-linux"] = "327a87bd69c6b60629a6e49a1725075711586797aeffd07de3e3245ee5a5153b",
                ["x86_64-linux"] = "23c232b0099bc34268eb9eb8bf14d4ac5087aef362ed1f6ad76d3cb7c40c1f7b",
            },
            trees = {
                ["aarch64-linux"] = "2fbec252192c7c0400bd5297d9ee4cfb03c5abf30e4bee8681e5578b37e8641c",
                ["x86_64-linux"] = "990d51027b05aa3a2489f81c72818cec970350acf1a52a5874b29cec35184f63",
            },
        },
        ["2.73.1"] = {
            digests = {
                ["aarch64-linux"] = "3bec241616475d39bc98d1e039e6e01ebc5ed108a990f5daedd0f7f35159c9d6",
                ["x86_64-linux"] = "2d767ae15277135cb3eafb9b2b03db1f59670b6722bf70a4defbdff2a86ec30e",
            },
            trees = {
                ["aarch64-linux"] = "bfed59d8c07ae3240f3499896c59634b99411ef64a699c464609a21b35afbc9d",
                ["x86_64-linux"] = "f9a0e4fe86662ead11315c89430bc0762a63c950e7ff731774560022b6b68c6f",
            },
        },
    },
}
