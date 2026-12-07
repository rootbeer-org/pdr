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
            default_version = "1.20.5",
        },
        ["aarch64-macos"] = {
            default_version = "1.20.5",
        },
        ["x86_64-linux"] = {
            default_version = "1.20.5",
        },
    },
    versions = {
        ["1.20.4"] = {
            digests = {
                ["aarch64-linux"] = "c3041595f6db56021d7b427d069c7175380d706e9bd96597d67911be6c95bcf2",
                ["aarch64-macos"] = "c3041595f6db56021d7b427d069c7175380d706e9bd96597d67911be6c95bcf2",
                ["x86_64-linux"] = "c3041595f6db56021d7b427d069c7175380d706e9bd96597d67911be6c95bcf2",
            },
        },
        ["1.20.5"] = {
            digests = {
                ["aarch64-linux"] = "eb31a0e3c4fd21528b644afc79387f1d227ce3cea8a89a361a789d091b18e519",
                ["aarch64-macos"] = "eb31a0e3c4fd21528b644afc79387f1d227ce3cea8a89a361a789d091b18e519",
                ["x86_64-linux"] = "eb31a0e3c4fd21528b644afc79387f1d227ce3cea8a89a361a789d091b18e519",
            },
        },
    },
}
