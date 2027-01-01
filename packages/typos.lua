return {
    name = "typos",
    description = "Find and fix spelling mistakes in source code",
    homepage = "https://github.com/crate-ci/typos",
    recipe_maintainers = { "tale" },
    default_license = "MIT OR Apache-2.0",
    upstream = {
        github = "crate-ci/typos",
        repository_id = 181782286,
        tag = "v{version}",
    },
    source = {
        url = "https://codeload.github.com/crate-ci/typos/tar.gz/refs/tags/{tag}",
        archive = "tar.gz",
        strip_prefix = "typos-{version}",
    },
    build = {
        backend = "rust",
        dependencies = {
            { package = "rust", kind = "build" },
        },
        rust = {
            packages = { "typos-cli" },
        },
    },
    outputs = {
        bins = { "typos" },
        checks = {
            { "typos", "--version" },
            { "typos", "--help" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            default_version = "1.54.0",
        },
        ["aarch64-macos"] = {
            default_version = "1.54.0",
        },
        ["x86_64-linux"] = {
            default_version = "1.54.0",
        },
    },
    versions = {
        ["1.53.0"] = {
            digests = {
                ["aarch64-linux"] = "ff47281e0ca32edd8489910d5e34c74236b65ccb271acc5f92c7d32eff8012a4",
                ["aarch64-macos"] = "ff47281e0ca32edd8489910d5e34c74236b65ccb271acc5f92c7d32eff8012a4",
                ["x86_64-linux"] = "ff47281e0ca32edd8489910d5e34c74236b65ccb271acc5f92c7d32eff8012a4",
            },
        },
        ["1.54.0"] = {
            digests = {
                ["aarch64-linux"] = "c0545235ac78ab94a74b5ac3fe41b0b75e0075d4859fd23d31837bd0e5935d0c",
                ["aarch64-macos"] = "c0545235ac78ab94a74b5ac3fe41b0b75e0075d4859fd23d31837bd0e5935d0c",
                ["x86_64-linux"] = "c0545235ac78ab94a74b5ac3fe41b0b75e0075d4859fd23d31837bd0e5935d0c",
            },
        },
    },
}
