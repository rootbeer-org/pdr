return {
    name = "delve",
    description = "Debug Go programs",
    homepage = "https://github.com/go-delve/delve",
    recipe_maintainers = { "tale" },
    default_license = "MIT",
    upstream = {
        github = "go-delve/delve",
        repository_id = 19994257,
        tag = "v{version}",
    },
    source = {
        url = "https://codeload.github.com/go-delve/delve/tar.gz/refs/tags/{tag}",
        archive = "tar.gz",
        strip_prefix = "delve-{version}",
    },
    build = {
        backend = "go",
        go = {
            binaries = {
                dlv = "./cmd/dlv",
            },
            variables = {
                ["main.Build"] = "{commit}",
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
        bins = { "dlv" },
        checks = {
            { "dlv", "version" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            default_version = "1.28.0",
        },
        ["aarch64-macos"] = {
            default_version = "1.28.0",
        },
        ["x86_64-linux"] = {
            default_version = "1.28.0",
        },
    },
    versions = {
        ["1.27.2"] = {
            digests = {
                ["aarch64-linux"] = "8ea5979dfc5978c9690dc1dd533a830815441dd33617f4a61bcdff7d2c3c7e90",
                ["aarch64-macos"] = "8ea5979dfc5978c9690dc1dd533a830815441dd33617f4a61bcdff7d2c3c7e90",
                ["x86_64-linux"] = "8ea5979dfc5978c9690dc1dd533a830815441dd33617f4a61bcdff7d2c3c7e90",
            },
            commit = "d116177dd925e085ba5dd340f8c644f4a1501a3b",
            revision = 2,
        },
        ["1.28.0"] = {
            digests = {
                ["aarch64-linux"] = "44cb6f1a7a4163b1f7782eeaa8ad98747c8d3067cd4ee97fb6128ee1c227dcda",
                ["aarch64-macos"] = "44cb6f1a7a4163b1f7782eeaa8ad98747c8d3067cd4ee97fb6128ee1c227dcda",
                ["x86_64-linux"] = "44cb6f1a7a4163b1f7782eeaa8ad98747c8d3067cd4ee97fb6128ee1c227dcda",
            },
            commit = "3dec3831421c56c7637ed2b7172de231a3e0215f",
        },
    },
}
