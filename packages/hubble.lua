return {
    name = "hubble",
    description = "Inspect Kubernetes network traffic with Cilium",
    homepage = "https://github.com/cilium/hubble",
    recipe_maintainers = { "tale" },
    default_license = "Apache-2.0",
    upstream = {
        github = "cilium/hubble",
        repository_id = 222612062,
        tag = "v{version}",
    },
    source = {
        url = "https://codeload.github.com/cilium/hubble/tar.gz/refs/tags/{tag}",
        archive = "tar.gz",
        strip_prefix = "hubble-{version}",
    },
    build = {
        backend = "go",
        go = {
            binaries = {
                hubble = ".",
            },
            variables = {
                ["github.com/cilium/cilium/hubble/pkg.Version"] = "{version}",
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
        bins = { "hubble" },
        checks = {
            { "hubble", "version" },
            { "hubble", "observe", "--help" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            default_version = "1.20.6",
        },
        ["aarch64-macos"] = {
            default_version = "1.20.6",
        },
        ["x86_64-linux"] = {
            default_version = "1.20.6",
        },
    },
    versions = {
        ["1.20.5"] = {
            digests = {
                ["aarch64-linux"] = "eb31a0e3c4fd21528b644afc79387f1d227ce3cea8a89a361a789d091b18e519",
                ["aarch64-macos"] = "eb31a0e3c4fd21528b644afc79387f1d227ce3cea8a89a361a789d091b18e519",
                ["x86_64-linux"] = "eb31a0e3c4fd21528b644afc79387f1d227ce3cea8a89a361a789d091b18e519",
            },
        },
        ["1.20.6"] = {
            digests = {
                ["aarch64-linux"] = "ded5d306e8a23004635540deaa886ce69e65ad3c681d788056a8b501c69b6e84",
                ["aarch64-macos"] = "ded5d306e8a23004635540deaa886ce69e65ad3c681d788056a8b501c69b6e84",
                ["x86_64-linux"] = "ded5d306e8a23004635540deaa886ce69e65ad3c681d788056a8b501c69b6e84",
            },
        },
    },
}
