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
            default_version = "2026.12.14",
        },
        ["aarch64-macos"] = {
            default_version = "2026.12.14",
        },
        ["x86_64-linux"] = {
            default_version = "2026.12.14",
        },
    },
    versions = {
        ["2026.12.07"] = {
            digests = {
                ["aarch64-linux"] = "2a481226561a7088e41994f17006b1c8e7dc6071f38adc9ee3d3ebe364339a12",
                ["aarch64-macos"] = "2a481226561a7088e41994f17006b1c8e7dc6071f38adc9ee3d3ebe364339a12",
                ["x86_64-linux"] = "2a481226561a7088e41994f17006b1c8e7dc6071f38adc9ee3d3ebe364339a12",
            },
        },
        ["2026.12.14"] = {
            digests = {
                ["aarch64-linux"] = "94be7d5e129745980bd45d7a8f988bd5778656065ff0879bf9ac43bbe7558ba0",
                ["aarch64-macos"] = "94be7d5e129745980bd45d7a8f988bd5778656065ff0879bf9ac43bbe7558ba0",
                ["x86_64-linux"] = "94be7d5e129745980bd45d7a8f988bd5778656065ff0879bf9ac43bbe7558ba0",
            },
        },
    },
}
