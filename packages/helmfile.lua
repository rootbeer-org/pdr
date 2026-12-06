return {
    name = "helmfile",
    description = "Manage Helm releases from configuration files",
    homepage = "https://helmfile.readthedocs.io/",
    recipe_maintainers = { "tale" },
    default_license = "MIT",
    upstream = {
        github = "helmfile/helmfile",
        repository_id = 474521466,
        tag = "v{version}",
    },
    source = {
        url = "https://codeload.github.com/helmfile/helmfile/tar.gz/refs/tags/{tag}",
        archive = "tar.gz",
        strip_prefix = "helmfile-{version}",
    },
    build = {
        backend = "go",
        go = {
            binaries = {
                helmfile = ".",
            },
            variables = {
                ["go.szostok.io/version.version"] = "{version}",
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
        bins = { "helmfile" },
        checks = {
            { "helmfile", "--version" },
            { "helmfile", "build", "--help" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            default_version = "1.8.7",
        },
        ["aarch64-macos"] = {
            default_version = "1.8.7",
        },
        ["x86_64-linux"] = {
            default_version = "1.8.7",
        },
    },
    versions = {
        ["1.8.6"] = {
            digests = {
                ["aarch64-linux"] = "b0aaa99fff72cae82517355a9bf49223ee58f962612825de87034ae04f708109",
                ["aarch64-macos"] = "b0aaa99fff72cae82517355a9bf49223ee58f962612825de87034ae04f708109",
                ["x86_64-linux"] = "b0aaa99fff72cae82517355a9bf49223ee58f962612825de87034ae04f708109",
            },
        },
        ["1.8.7"] = {
            digests = {
                ["aarch64-linux"] = "8aa4c73f64b791857fa41070627eba520439d4708128590acc43b472cad5957a",
                ["aarch64-macos"] = "8aa4c73f64b791857fa41070627eba520439d4708128590acc43b472cad5957a",
                ["x86_64-linux"] = "8aa4c73f64b791857fa41070627eba520439d4708128590acc43b472cad5957a",
            },
        },
    },
}
