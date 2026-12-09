return {
    name = "golangci-lint",
    description = "Run Go linters",
    homepage = "https://golangci-lint.run/",
    recipe_maintainers = { "tale" },
    default_license = "GPL-3.0-only",
    upstream = {
        github = "golangci/golangci-lint",
        repository_id = 132145189,
        tag = "v{version}",
    },
    source = {
        url = "https://codeload.github.com/golangci/golangci-lint/tar.gz/refs/tags/{tag}",
        archive = "tar.gz",
        strip_prefix = "golangci-lint-{version}",
    },
    build = {
        backend = "go",
        go = {
            binaries = {
                ["golangci-lint"] = "./cmd/golangci-lint",
            },
            variables = {
                ["main.version"] = "{version}",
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
        bins = { "golangci-lint" },
        checks = {
            { "golangci-lint", "version" },
            { "golangci-lint", "help", "linters" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            default_version = "2.16.0",
        },
        ["aarch64-macos"] = {
            default_version = "2.16.0",
        },
        ["x86_64-linux"] = {
            default_version = "2.16.0",
        },
    },
    versions = {
        ["2.15.0"] = {
            digests = {
                ["aarch64-linux"] = "5411598703f014f1128b209f3d46da6f9f2c99a68783c90f846b4db1c8c08742",
                ["aarch64-macos"] = "5411598703f014f1128b209f3d46da6f9f2c99a68783c90f846b4db1c8c08742",
                ["x86_64-linux"] = "5411598703f014f1128b209f3d46da6f9f2c99a68783c90f846b4db1c8c08742",
            },
        },
        ["2.16.0"] = {
            digests = {
                ["aarch64-linux"] = "06ae7c50ba351b53dab67ea7373b8b5bde3e3ad3039bcd0c26b4a9d978ed1d8d",
                ["aarch64-macos"] = "06ae7c50ba351b53dab67ea7373b8b5bde3e3ad3039bcd0c26b4a9d978ed1d8d",
                ["x86_64-linux"] = "06ae7c50ba351b53dab67ea7373b8b5bde3e3ad3039bcd0c26b4a9d978ed1d8d",
            },
        },
    },
}
