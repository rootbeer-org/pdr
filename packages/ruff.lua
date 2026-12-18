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
            default_version = "0.17.8",
        },
        ["aarch64-macos"] = {
            default_version = "0.17.8",
        },
        ["x86_64-linux"] = {
            default_version = "0.17.8",
        },
    },
    versions = {
        ["0.17.7"] = {
            digests = {
                ["aarch64-linux"] = "ae77a6d547743f00b3ce034dac81b6ba0cbf5382abd77e99d2f9e326936f30d0",
                ["aarch64-macos"] = "ae77a6d547743f00b3ce034dac81b6ba0cbf5382abd77e99d2f9e326936f30d0",
                ["x86_64-linux"] = "ae77a6d547743f00b3ce034dac81b6ba0cbf5382abd77e99d2f9e326936f30d0",
            },
        },
        ["0.17.8"] = {
            digests = {
                ["aarch64-linux"] = "53c5da87b7e8741be2d75889d4ad9481518e2877194fec9454d6f50446fe6965",
                ["aarch64-macos"] = "53c5da87b7e8741be2d75889d4ad9481518e2877194fec9454d6f50446fe6965",
                ["x86_64-linux"] = "53c5da87b7e8741be2d75889d4ad9481518e2877194fec9454d6f50446fe6965",
            },
        },
    },
}
