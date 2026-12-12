return {
    name = "broot",
    description = "Navigate directory trees",
    homepage = "https://dystroy.org/broot/",
    recipe_maintainers = { "tale" },
    default_license = "MIT",
    upstream = {
        github = "Canop/broot",
        repository_id = 157766521,
        tag = "v{version}",
    },
    source = {
        url = "https://codeload.github.com/Canop/broot/tar.gz/refs/tags/{tag}",
        archive = "tar.gz",
        strip_prefix = "broot-{version}",
    },
    build = {
        backend = "rust",
        dependencies = {
            { package = "rust", kind = "build" },
        },
        rust = {
            packages = { "broot" },
        },
    },
    outputs = {
        bins = { "broot" },
        checks = {
            { "broot", "--version" },
            { "broot", "--print-shell-function", "bash" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            default_version = "1.63.0",
        },
        ["aarch64-macos"] = {
            default_version = "1.63.0",
        },
        ["x86_64-linux"] = {
            default_version = "1.63.0",
        },
    },
    versions = {
        ["1.62.0"] = {
            digests = {
                ["aarch64-linux"] = "7c3445a6eef45fe67fe2e1f4e0e1f9dca796237d6303615e31b07798cc1716ba",
                ["aarch64-macos"] = "7c3445a6eef45fe67fe2e1f4e0e1f9dca796237d6303615e31b07798cc1716ba",
                ["x86_64-linux"] = "7c3445a6eef45fe67fe2e1f4e0e1f9dca796237d6303615e31b07798cc1716ba",
            },
        },
        ["1.63.0"] = {
            digests = {
                ["aarch64-linux"] = "e3543b9946ec281a30168ff8e5781775b9d5a7be38741ea56bd5edf2a7f2480a",
                ["aarch64-macos"] = "e3543b9946ec281a30168ff8e5781775b9d5a7be38741ea56bd5edf2a7f2480a",
                ["x86_64-linux"] = "e3543b9946ec281a30168ff8e5781775b9d5a7be38741ea56bd5edf2a7f2480a",
            },
        },
    },
}
