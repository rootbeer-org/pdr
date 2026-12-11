return {
    name = "gh",
    aliases = { "github-cli" },
    description = "Work with GitHub from the command line",
    homepage = "https://cli.github.com/",
    recipe_maintainers = { "tale" },
    default_license = "MIT",
    upstream = {
        github = "cli/cli",
        repository_id = 212613049,
        tag = "v{version}",
    },
    source = {
        url = "https://codeload.github.com/cli/cli/tar.gz/refs/tags/{tag}",
        archive = "tar.gz",
        strip_prefix = "cli-{version}",
    },
    build = {
        backend = "go",
        go = {
            binaries = {
                gh = "./cmd/gh",
            },
            variables = {
                ["github.com/cli/cli/v2/internal/build.Version"] = "{version}",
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
        bins = { "gh" },
        checks = {
            { "gh", "--version" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            default_version = "2.107.0",
        },
        ["aarch64-macos"] = {
            default_version = "2.107.0",
        },
        ["x86_64-linux"] = {
            default_version = "2.107.0",
        },
    },
    versions = {
        ["2.106.1"] = {
            digests = {
                ["aarch64-linux"] = "d466990f0fd150049e82d780b4144f950bc40c1e163945f42909a26d7a882544",
                ["aarch64-macos"] = "d466990f0fd150049e82d780b4144f950bc40c1e163945f42909a26d7a882544",
                ["x86_64-linux"] = "d466990f0fd150049e82d780b4144f950bc40c1e163945f42909a26d7a882544",
            },
        },
        ["2.107.0"] = {
            digests = {
                ["aarch64-linux"] = "ad3c9d7e9c307940753d0c7121563e33e5c1f7d5912f3a6cdba97c2cbce9b2b6",
                ["aarch64-macos"] = "ad3c9d7e9c307940753d0c7121563e33e5c1f7d5912f3a6cdba97c2cbce9b2b6",
                ["x86_64-linux"] = "ad3c9d7e9c307940753d0c7121563e33e5c1f7d5912f3a6cdba97c2cbce9b2b6",
            },
        },
    },
}
