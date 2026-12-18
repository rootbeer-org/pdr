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
            default_version = "2.73.0",
        },
        ["aarch64-macos"] = {
            target = "macos-aarch64",
            default_version = "2.69.0",
        },
        ["x86_64-linux"] = {
            target = "linux-amd64",
            default_version = "2.73.0",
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
        ["2.72.0"] = {
            digests = {
                ["aarch64-linux"] = "18302635aea6e4cd91a6d82cda4da8f740c54daea37699a275dce5ccff952dd4",
                ["x86_64-linux"] = "bb18afe171c65e12fed88ee0f5e5b26031412d6b9c21d6d65d6ebee15ef8e083",
            },
            trees = {
                ["aarch64-linux"] = "e68584aee894de5712cfbd9b6464846373f11e99a8796e1d5700c269fc68503f",
                ["x86_64-linux"] = "5dd3cddbca8017b0fe140841341f9a0b0ff9c6fb737437eccc1024d0512e4e18",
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
    },
}
