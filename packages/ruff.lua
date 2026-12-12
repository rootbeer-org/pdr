return {
    name = "ruff",
    description = "Lint and format Python code",
    homepage = "https://docs.astral.sh/ruff/",
    recipe_maintainers = { "tale" },
    default_license = "MIT",
    upstream = {
        github = "astral-sh/ruff",
        repository_id = 523043277,
        tag = "{version}",
    },
    source = {
        url = "https://codeload.github.com/astral-sh/ruff/tar.gz/refs/tags/{tag}",
        archive = "tar.gz",
        strip_prefix = "ruff-{version}",
    },
    build = {
        backend = "rust",
        dependencies = {
            { package = "rust", kind = "build" },
        },
        rust = {
            packages = { "ruff" },
        },
    },
    outputs = {
        bins = { "ruff" },
        checks = {
            { "ruff", "--version" },
            { "ruff", "rule", "F401" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            default_version = "0.17.7",
        },
        ["aarch64-macos"] = {
            default_version = "0.17.7",
        },
        ["x86_64-linux"] = {
            default_version = "0.17.7",
        },
    },
    versions = {
        ["0.17.6"] = {
            digests = {
                ["aarch64-linux"] = "2c7f6831696e0c8653829d8a6ceb02b97ec2d00673385a7931c52471a5fe30a0",
                ["aarch64-macos"] = "2c7f6831696e0c8653829d8a6ceb02b97ec2d00673385a7931c52471a5fe30a0",
                ["x86_64-linux"] = "2c7f6831696e0c8653829d8a6ceb02b97ec2d00673385a7931c52471a5fe30a0",
            },
        },
        ["0.17.7"] = {
            digests = {
                ["aarch64-linux"] = "ae77a6d547743f00b3ce034dac81b6ba0cbf5382abd77e99d2f9e326936f30d0",
                ["aarch64-macos"] = "ae77a6d547743f00b3ce034dac81b6ba0cbf5382abd77e99d2f9e326936f30d0",
                ["x86_64-linux"] = "ae77a6d547743f00b3ce034dac81b6ba0cbf5382abd77e99d2f9e326936f30d0",
            },
        },
    },
}
