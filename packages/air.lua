return {
    name = "air",
    description = "Reload Go applications during development",
    homepage = "https://github.com/air-verse/air",
    recipe_maintainers = { "tale" },
    default_license = "GPL-3.0-only",
    upstream = {
        github = "air-verse/air",
        repository_id = 106704041,
        tag = "v{version}",
    },
    source = {
        url = "https://codeload.github.com/air-verse/air/tar.gz/refs/tags/{tag}",
        archive = "tar.gz",
        strip_prefix = "air-{version}",
    },
    build = {
        backend = "go",
        go = {
            binaries = {
                air = ".",
            },
            variables = {
                ["main.airVersion"] = "{version}",
            },
        },
        dependencies = {
            {
                package = "go",
                kind = "build",
            },
        },
    },
    outputs = {
        bins = { "air" },
        checks = {
            { "air", "-v" },
            { "air", "-h" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            default_version = "1.69.0",
        },
        ["aarch64-macos"] = {
            default_version = "1.69.0",
        },
        ["x86_64-linux"] = {
            default_version = "1.69.0",
        },
    },
    versions = {
        ["1.68.0"] = {
            digests = {
                ["aarch64-linux"] = "aa1d7d3b83e88efa9150adb3f60a5c9b11fed6d5d7932dc4dc488f970642858d",
                ["aarch64-macos"] = "aa1d7d3b83e88efa9150adb3f60a5c9b11fed6d5d7932dc4dc488f970642858d",
                ["x86_64-linux"] = "aa1d7d3b83e88efa9150adb3f60a5c9b11fed6d5d7932dc4dc488f970642858d",
            },
        },
        ["1.69.0"] = {
            digests = {
                ["aarch64-linux"] = "0066735431d6c39e6e9d328dcc8004f58e2bc8fb06d89bbcd0b6ccf8772827c9",
                ["aarch64-macos"] = "0066735431d6c39e6e9d328dcc8004f58e2bc8fb06d89bbcd0b6ccf8772827c9",
                ["x86_64-linux"] = "0066735431d6c39e6e9d328dcc8004f58e2bc8fb06d89bbcd0b6ccf8772827c9",
            },
        },
    },
}
