return {
    name = "prtui",
    description = "Review GitHub pull requests in the terminal",
    homepage = "https://github.com/tale/prtui",
    recipe_maintainers = { "tale" },
    default_license = "MIT",
    upstream = {
        github = "tale/prtui",
        repository_id = 1333872697,
        tag = "v{version}",
    },
    prebuilt = {
        github = "tale/prtui",
        tag = "v{version}",
        asset = "prtui-{tag}-{target}.tar.gz",
    },
    outputs = {
        bins = { "prtui" },
        checks = {
            { "prtui", "--version" },
            { "prtui", "--help" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            target = "aarch64-unknown-linux-gnu",
            default_version = "0.6.0",
        },
        ["aarch64-macos"] = {
            target = "aarch64-apple-darwin",
            default_version = "0.6.0",
        },
        ["x86_64-linux"] = {
            target = "x86_64-unknown-linux-gnu",
            default_version = "0.6.0",
        },
    },
    versions = {
        ["0.5.0"] = {
            digests = {
                ["aarch64-linux"] = "7d109d372935ce393dd87e7bb20b2937632fc33fd4b016aa12c91d74eada417a",
                ["aarch64-macos"] = "00d00b0bb7a1ea8e1911204099d3247eb458303c6d2cf224735b8452304220c5",
                ["x86_64-linux"] = "f117d9e4eab8b0798b43c0a3e4eb846b46e46467abcad2f2326eea8a49675496",
            },
        },
        ["0.6.0"] = {
            digests = {
                ["aarch64-linux"] = "b3a90e081615f2128d1bc86609fee8c7ceee7ab57bb060c44c317c93071b1d21",
                ["aarch64-macos"] = "3594f83cee09dc59fea501af52dc0f3bdc38d8795fcfcdcdd825ac923769f8a1",
                ["x86_64-linux"] = "f5152e114c27966a51fd289a1d3b1ac5c6f4b98597e7d65b0c529db85ac73bd0",
            },
            trees = {
                ["aarch64-linux"] = "783a36e95fb38fc86f3edd1d74f0b7ad48c625d3cc9f891e8dab00c7c29eb034",
                ["aarch64-macos"] = "8ec790452f7180de7267764128189ae0ecc09f02edd4a257dd9a9e47f3b9b70d",
                ["x86_64-linux"] = "548f90695e497e8ab90431a0e008c49f796bb2b362d633fc2dfbf5487c4381df",
            },
        },
    },
}
