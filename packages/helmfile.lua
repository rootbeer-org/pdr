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
            default_version = "1.9.0",
        },
        ["aarch64-macos"] = {
            default_version = "1.9.0",
        },
        ["x86_64-linux"] = {
            default_version = "1.9.0",
        },
    },
    versions = {
        ["1.8.7"] = {
            digests = {
                ["aarch64-linux"] = "8aa4c73f64b791857fa41070627eba520439d4708128590acc43b472cad5957a",
                ["aarch64-macos"] = "8aa4c73f64b791857fa41070627eba520439d4708128590acc43b472cad5957a",
                ["x86_64-linux"] = "8aa4c73f64b791857fa41070627eba520439d4708128590acc43b472cad5957a",
            },
        },
        ["1.9.0"] = {
            digests = {
                ["aarch64-linux"] = "d9f4068c7be1a9501426aeb9f4f76f7091ca29fa6d34f2bfd82250fbc9c0b360",
                ["aarch64-macos"] = "d9f4068c7be1a9501426aeb9f4f76f7091ca29fa6d34f2bfd82250fbc9c0b360",
                ["x86_64-linux"] = "d9f4068c7be1a9501426aeb9f4f76f7091ca29fa6d34f2bfd82250fbc9c0b360",
            },
        },
    },
}
