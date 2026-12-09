return {
    name = "dasel",
    description = "Query and transform structured data",
    homepage = "https://daseldocs.tomwright.me/",
    recipe_maintainers = { "tale" },
    default_license = "MIT",
    upstream = {
        github = "TomWright/dasel",
        repository_id = 297615696,
        tag = "v{version}",
    },
    source = {
        url = "https://codeload.github.com/TomWright/dasel/tar.gz/refs/tags/{tag}",
        archive = "tar.gz",
        strip_prefix = "dasel-{version}",
    },
    build = {
        backend = "go",
        go = {
            binaries = {
                dasel = "./cmd/dasel",
            },
            variables = {
                ["github.com/tomwright/dasel/v3/internal.Version"] = "v{version}",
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
        bins = { "dasel" },
        checks = {
            { "dasel", "version" },
            { "dasel", "--help" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            default_version = "3.12.0",
        },
        ["aarch64-macos"] = {
            default_version = "3.12.0",
        },
        ["x86_64-linux"] = {
            default_version = "3.12.0",
        },
    },
    versions = {
        ["3.11.2"] = {
            digests = {
                ["aarch64-linux"] = "5471fe33b28c98efed2b1a13431ed24097785f56a24dc9fb15e37b1e266446e1",
                ["aarch64-macos"] = "5471fe33b28c98efed2b1a13431ed24097785f56a24dc9fb15e37b1e266446e1",
                ["x86_64-linux"] = "5471fe33b28c98efed2b1a13431ed24097785f56a24dc9fb15e37b1e266446e1",
            },
            revision = 4,
        },
        ["3.12.0"] = {
            digests = {
                ["aarch64-linux"] = "1564a6a5b7c8c83a25ba9b54a6f2785de9f082f8e3e56beb581dfbb1573fc63a",
                ["aarch64-macos"] = "1564a6a5b7c8c83a25ba9b54a6f2785de9f082f8e3e56beb581dfbb1573fc63a",
                ["x86_64-linux"] = "1564a6a5b7c8c83a25ba9b54a6f2785de9f082f8e3e56beb581dfbb1573fc63a",
            },
        },
    },
}
