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
            default_version = "1.68.0",
        },
        ["aarch64-macos"] = {
            default_version = "1.68.0",
        },
        ["x86_64-linux"] = {
            default_version = "1.68.0",
        },
    },
    versions = {
        ["1.67.7"] = {
            digests = {
                ["aarch64-linux"] = "855c5d1f05ad2bc6a46eea6727a64c1f915c403b446ee460e099b1323df78f31",
                ["aarch64-macos"] = "855c5d1f05ad2bc6a46eea6727a64c1f915c403b446ee460e099b1323df78f31",
                ["x86_64-linux"] = "855c5d1f05ad2bc6a46eea6727a64c1f915c403b446ee460e099b1323df78f31",
            },
        },
        ["1.68.0"] = {
            digests = {
                ["aarch64-linux"] = "aa1d7d3b83e88efa9150adb3f60a5c9b11fed6d5d7932dc4dc488f970642858d",
                ["aarch64-macos"] = "aa1d7d3b83e88efa9150adb3f60a5c9b11fed6d5d7932dc4dc488f970642858d",
                ["x86_64-linux"] = "aa1d7d3b83e88efa9150adb3f60a5c9b11fed6d5d7932dc4dc488f970642858d",
            },
        },
    },
}
