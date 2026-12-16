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
            default_version = "2026.12.9",
        },
        ["aarch64-macos"] = {
            target = "macos-arm64",
            default_version = "2026.12.9",
        },
        ["x86_64-linux"] = {
            target = "linux-x64-musl",
            default_version = "2026.12.9",
        },
    },
    versions = {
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
        ["2026.12.9"] = {
            digests = {
                ["aarch64-linux"] = "17c6a007627a0265b924368d52377bea1709a31dc9d623f19a85c2ccb10e882a",
                ["aarch64-macos"] = "e0a31271438508c2de0fa2318ee1005cc0f0ecefd2be02b294fd18d8f1e99986",
                ["x86_64-linux"] = "1ecf29db3e9d972e4b4a8871029c180c7c53b674d76bc2f8aa27961d059559b0",
            },
            trees = {
                ["aarch64-linux"] = "fb6c1439fa316b5007bc3fcab0ec36d76f929b2ddabf653356ee51fefe620f19",
                ["aarch64-macos"] = "296c4e5ed4259fb996e07493db114289a8108291bb1df6bc89cbbd9b6ca5b8c8",
                ["x86_64-linux"] = "121d36439566daea20cf6019825f3fd5df895a8d067eb5f0c327b08da5c9b312",
            },
        },
    },
}
