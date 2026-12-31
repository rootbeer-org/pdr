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
            default_version = "2.74.0",
        },
        ["aarch64-macos"] = {
            target = "macos-aarch64",
            default_version = "2.69.0",
        },
        ["x86_64-linux"] = {
            target = "linux-amd64",
            default_version = "2.74.0",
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
        ["2.74.0"] = {
            digests = {
                ["aarch64-linux"] = "d4accc5b12911020246163bf361affd0df2e6493fa360b466ba166816abc9b9f",
                ["x86_64-linux"] = "bda5df839315a261a5795b72e62d3ac8cceb76bcfb72449be9325d2b3bc2f1d8",
            },
            trees = {
                ["aarch64-linux"] = "dec2548e543f1e606d3c4ce15d92a1a28c2ecee7f9b754fb05f7a9521ef8d495",
                ["x86_64-linux"] = "ceae38f9fa6f06cc6d3ec69cf64e33e61a19ae632be86701a31551a455a9769f",
            },
        },
    },
}
