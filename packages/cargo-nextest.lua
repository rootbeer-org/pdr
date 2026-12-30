return {
    name = "cargo-nextest",
    aliases = { "nextest" },
    description = "Run Rust tests faster",
    homepage = "https://nexte.st/",
    recipe_maintainers = { "tale" },
    default_license = "MIT OR Apache-2.0",
    upstream = {
        github = "nextest-rs/nextest",
        repository_id = 456728202,
        tag = "cargo-nextest-{version}",
    },
    source = {
        url = "https://codeload.github.com/nextest-rs/nextest/tar.gz/refs/tags/{tag}",
        archive = "tar.gz",
        strip_prefix = "nextest-cargo-nextest-{version}",
    },
    build = {
        backend = "rust",
        dependencies = {
            { package = "rust", kind = "build" },
        },
        rust = {
            packages = { "cargo-nextest" },
            features = { "default-no-update" },
            no_default_features = true,
        },
    },
    outputs = {
        bins = { "cargo-nextest" },
        checks = {
            { "cargo-nextest", "nextest", "--version" },
            { "cargo-nextest", "nextest", "run", "--help" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            default_version = "0.9.155",
        },
        ["aarch64-macos"] = {
            default_version = "0.9.155",
            build = {
                backend = "rust",
                dependencies = {
                    { package = "rust", kind = "build" },
                },
                rust = {
                    packages = { "cargo-nextest" },
                    no_default_features = true,
                },
            },
        },
        ["x86_64-linux"] = {
            default_version = "0.9.155",
        },
    },
    versions = {
        ["0.9.154"] = {
            digests = {
                ["aarch64-linux"] = "a28b89f691c23ad41b0181598be87863878dc1b2be4a8e24716abbe39c6e6205",
                ["aarch64-macos"] = "a28b89f691c23ad41b0181598be87863878dc1b2be4a8e24716abbe39c6e6205",
                ["x86_64-linux"] = "a28b89f691c23ad41b0181598be87863878dc1b2be4a8e24716abbe39c6e6205",
            },
        },
        ["0.9.155"] = {
            digests = {
                ["aarch64-linux"] = "48e9549c07610870653bd32a2034200998adaf2566a86b2cd4d45869ea72070c",
                ["aarch64-macos"] = "48e9549c07610870653bd32a2034200998adaf2566a86b2cd4d45869ea72070c",
                ["x86_64-linux"] = "48e9549c07610870653bd32a2034200998adaf2566a86b2cd4d45869ea72070c",
            },
        },
    },
}
