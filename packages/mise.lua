return {
    name = "mise",
    description = "Manage development tools and tasks",
    homepage = "https://mise.jdx.dev",
    recipe_maintainers = { "tale" },
    default_license = "MIT",
    upstream = {
        github = "jdx/mise",
        repository_id = 586920414,
        tag = "v{version}",
    },
    prebuilt = {
        github = "jdx/mise",
        tag = "v{version}",
        asset = "mise-{tag}-{target}.tar.gz",
    },
    outputs = {
        bins = { "mise" },
        checks = {
            { "mise", "--version" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            target = "linux-arm64-musl",
            default_version = "2026.12.8",
        },
        ["aarch64-macos"] = {
            target = "macos-arm64",
            default_version = "2026.12.8",
        },
        ["x86_64-linux"] = {
            target = "linux-x64-musl",
            default_version = "2026.12.8",
        },
    },
    versions = {
        ["2026.12.7"] = {
            digests = {
                ["aarch64-linux"] = "deaef2c7fcef7ff26f54e7f4b0d4108f8878a34ea8f9c960b1c6354532a7cdf8",
                ["aarch64-macos"] = "7cbd0558282ef21460144b5e0f12a4b2fdcf2bc86b958dd81f7f2a21e6db6a8c",
                ["x86_64-linux"] = "91b64fe04d0d23b32c52d8045e41872c680f7d5710e1c5f387da4b84c037f907",
            },
            trees = {
                ["aarch64-linux"] = "d47a87f1887afbf4447ca8f0d99f8b78cfdf57ff81d77b788dd50bd74ddde868",
                ["aarch64-macos"] = "8653044c0086f3ea05c0f2b4ed63e29963365ca2295fe73612874e8325364548",
                ["x86_64-linux"] = "bc75ddf478b4f3dbfa39a99c0de89f5c2ed344fb8f0a10371738af06e145fdef",
            },
        },
        ["2026.12.8"] = {
            digests = {
                ["aarch64-linux"] = "15736c151bbf552ee88a425d04281dfaa68be686d0e2659409a90994ee7afd23",
                ["aarch64-macos"] = "4f6c7f7afdbf5286cf3a7c53b36be38012b9f84094611a24b40fc24e83ab617b",
                ["x86_64-linux"] = "a1dd94dac6bb6cb9b4bd040b15b9654bd1c8ebc7340e65515684003e39b92c2d",
            },
            trees = {
                ["aarch64-linux"] = "3b83b97b59671bb52584909763425e2115fd93ca0d006f76ba7f5efa49449c58",
                ["aarch64-macos"] = "77f895eae12480b5aacd1765bb2d81c6237748c9e1eb9334fadec4d759cea28b",
                ["x86_64-linux"] = "9cdd52222311cca2a7f776200f626a8ac274fc4371bb6aed404ccc04062f1de7",
            },
        },
    },
}
