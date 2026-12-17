return {
    name = "syft",
    description = "Generate software bills of materials",
    homepage = "https://github.com/anchore/syft",
    recipe_maintainers = { "tale" },
    default_license = "Apache-2.0",
    upstream = {
        github = "anchore/syft",
        repository_id = 262126497,
        tag = "v{version}",
    },
    source = {
        url = "https://codeload.github.com/anchore/syft/tar.gz/refs/tags/{tag}",
        archive = "tar.gz",
        strip_prefix = "syft-{version}",
    },
    build = {
        backend = "go",
        go = {
            binaries = {
                syft = "./cmd/syft",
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
        bins = { "syft" },
        checks = {
            { "syft", "version" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            default_version = "1.58.0",
        },
        ["aarch64-macos"] = {
            default_version = "1.58.0",
        },
        ["x86_64-linux"] = {
            default_version = "1.58.0",
        },
    },
    versions = {
        ["1.57.2"] = {
            digests = {
                ["aarch64-linux"] = "1cf84a0b5481cc9b6bfa158e2cf1f51a69f4b3d2da1bb79be25511891f2dc473",
                ["aarch64-macos"] = "1cf84a0b5481cc9b6bfa158e2cf1f51a69f4b3d2da1bb79be25511891f2dc473",
                ["x86_64-linux"] = "1cf84a0b5481cc9b6bfa158e2cf1f51a69f4b3d2da1bb79be25511891f2dc473",
            },
        },
        ["1.58.0"] = {
            digests = {
                ["aarch64-linux"] = "6c1029eee0ec6cc1f038b0114ede1d849a379b2127e41fd459577e643f1986b0",
                ["aarch64-macos"] = "6c1029eee0ec6cc1f038b0114ede1d849a379b2127e41fd459577e643f1986b0",
                ["x86_64-linux"] = "6c1029eee0ec6cc1f038b0114ede1d849a379b2127e41fd459577e643f1986b0",
            },
        },
    },
}
