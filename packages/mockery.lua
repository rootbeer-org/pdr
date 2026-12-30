return {
    name = "mockery",
    description = "Generate Go interface mocks",
    homepage = "https://vektra.github.io/mockery/",
    recipe_maintainers = { "tale" },
    default_license = "BSD-3-Clause",
    upstream = {
        github = "vektra/mockery",
        repository_id = 23586998,
        tag = "v{version}",
    },
    source = {
        url = "https://codeload.github.com/vektra/mockery/tar.gz/refs/tags/{tag}",
        archive = "tar.gz",
        strip_prefix = "mockery-{version}",
    },
    build = {
        backend = "go",
        go = {
            binaries = {
                mockery = ".",
            },
            variables = {
                ["github.com/vektra/mockery/v3/internal/logging.SemVer"] = "v{version}",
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
        bins = { "mockery" },
        checks = {
            { "mockery", "version" },
            { "mockery", "--help" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            default_version = "3.10.0",
        },
        ["aarch64-macos"] = {
            default_version = "3.10.0",
        },
        ["x86_64-linux"] = {
            default_version = "3.10.0",
        },
    },
    versions = {
        ["3.10.0"] = {
            digests = {
                ["aarch64-linux"] = "43d63f2382030f65ef781fd262bf10ffdbd845d32d47259d5d05fc8b46d3b36e",
                ["aarch64-macos"] = "43d63f2382030f65ef781fd262bf10ffdbd845d32d47259d5d05fc8b46d3b36e",
                ["x86_64-linux"] = "43d63f2382030f65ef781fd262bf10ffdbd845d32d47259d5d05fc8b46d3b36e",
            },
        },
        ["3.9.2"] = {
            digests = {
                ["aarch64-linux"] = "99be2b46da10d1486e1a8860bf184a4098231b1e16894fb447b89ab61f236452",
                ["aarch64-macos"] = "99be2b46da10d1486e1a8860bf184a4098231b1e16894fb447b89ab61f236452",
                ["x86_64-linux"] = "99be2b46da10d1486e1a8860bf184a4098231b1e16894fb447b89ab61f236452",
            },
        },
    },
}
