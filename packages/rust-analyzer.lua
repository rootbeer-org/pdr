return {
    name = "rust-analyzer",
    description = "Rust language server",
    homepage = "https://rust-analyzer.github.io/",
    recipe_maintainers = { "tale" },
    default_license = "MIT OR Apache-2.0",
    upstream = {
        github = "rust-lang/rust-analyzer",
        repository_id = 115039706,
        tag = "{version}",
        separator = "-",
    },
    source = {
        url = "https://codeload.github.com/rust-lang/rust-analyzer/tar.gz/refs/tags/{tag}",
        archive = "tar.gz",
        strip_prefix = "rust-analyzer-{tag}",
    },
    build = {
        backend = "rust",
        dependencies = {
            { package = "rust", kind = "build" },
        },
        rust = {
            packages = { "rust-analyzer" },
            environment = {
                CFG_RELEASE = "{tag}",
            },
        },
    },
    outputs = {
        bins = { "rust-analyzer" },
        checks = {
            { "rust-analyzer", "--version" },
            { "rust-analyzer", "--print-config-schema" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            default_version = "2026.12.21",
        },
        ["aarch64-macos"] = {
            default_version = "2026.12.21",
        },
        ["x86_64-linux"] = {
            default_version = "2026.12.21",
        },
    },
    versions = {
        ["2026.12.14"] = {
            digests = {
                ["aarch64-linux"] = "94be7d5e129745980bd45d7a8f988bd5778656065ff0879bf9ac43bbe7558ba0",
                ["aarch64-macos"] = "94be7d5e129745980bd45d7a8f988bd5778656065ff0879bf9ac43bbe7558ba0",
                ["x86_64-linux"] = "94be7d5e129745980bd45d7a8f988bd5778656065ff0879bf9ac43bbe7558ba0",
            },
        },
        ["2026.12.21"] = {
            digests = {
                ["aarch64-linux"] = "0ebe2065f62c622b1af0f54437783b99413906ef1c115ed34e9022f1ddb23dc0",
                ["aarch64-macos"] = "0ebe2065f62c622b1af0f54437783b99413906ef1c115ed34e9022f1ddb23dc0",
                ["x86_64-linux"] = "0ebe2065f62c622b1af0f54437783b99413906ef1c115ed34e9022f1ddb23dc0",
            },
        },
    },
}
