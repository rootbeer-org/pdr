return {
    name = "dufs",
    description = "Serve and share files over HTTP",
    homepage = "https://github.com/sigoden/dufs",
    recipe_maintainers = { "tale" },
    default_license = "MIT OR Apache-2.0",
    upstream = {
        github = "sigoden/dufs",
        repository_id = 496605552,
        tag = "v{version}",
    },
    outputs = {
        bins = { "dufs" },
        checks = {
            { "dufs", "--version" },
            { "dufs", "--help" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            target = "aarch64-unknown-linux-musl",
            default_version = "0.48.0",
            prebuilt = {
                github = "sigoden/dufs",
                tag = "v{version}",
                asset = "dufs-{tag}-{target}.tar.gz",
            },
        },
        ["aarch64-macos"] = {
            default_version = "0.48.0",
            source = {
                url = "https://codeload.github.com/sigoden/dufs/tar.gz/refs/tags/{tag}",
                archive = "tar.gz",
                strip_prefix = "dufs-{version}",
            },
            build = {
                backend = "rust",
                dependencies = {
                    { package = "rust", kind = "build" },
                },
                rust = {
                    packages = { "dufs" },
                },
            },
        },
        ["x86_64-linux"] = {
            target = "x86_64-unknown-linux-musl",
            default_version = "0.48.0",
            prebuilt = {
                github = "sigoden/dufs",
                tag = "v{version}",
                asset = "dufs-{tag}-{target}.tar.gz",
            },
        },
    },
    versions = {
        ["0.47.0"] = {
            digests = {
                ["aarch64-linux"] = "faf1c961ad47c5d636b14956b6279e1278453517cd5d3c274d21d522b495800a",
                ["aarch64-macos"] = "bab9d4fa1654adc6c88523b61bb8697f575334248cf554282e1f87e2329c0569",
                ["x86_64-linux"] = "c715c44b195f6133ca0f47e6fdc8d6015ec64b7fd9ac8e1c578ca23a92206aa4",
            },
        },
        ["0.48.0"] = {
            digests = {
                ["aarch64-linux"] = "582e522d84c0570b4f61b5eeeab6cbc85cedc08929c8209329db0bfc39aa59c8",
                ["aarch64-macos"] = "c13a4df0ad3aa08929a40fc9538885694e75963fe8a84281ff0acf0fe517eafe",
                ["x86_64-linux"] = "a767f6fe118d61e73cffdf32108d9a9688d4f3286ed215c4e32ed4ceb71b20be",
            },
            trees = {
                ["aarch64-linux"] = "53c8269fc2016bb607ccc794e46f9841d28dd0eff23ff21b2d9001c8208f4756",
                ["x86_64-linux"] = "f6ab9ca87d8dcdb23b48ee389e39e7b11860d47c8b7cd0fc737269a2a670f583",
            },
        },
    },
}
