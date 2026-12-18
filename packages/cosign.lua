return {
    name = "cosign",
    description = "Sign and verify container images and files",
    homepage = "https://docs.sigstore.dev/cosign/",
    recipe_maintainers = { "tale" },
    default_license = "Apache-2.0",
    upstream = {
        github = "sigstore/cosign",
        repository_id = 335952417,
        tag = "v{version}",
    },
    source = {
        url = "https://codeload.github.com/sigstore/cosign/tar.gz/refs/tags/{tag}",
        archive = "tar.gz",
        strip_prefix = "cosign-{version}",
    },
    build = {
        backend = "go",
        go = {
            binaries = {
                cosign = "./cmd/cosign",
            },
            variables = {
                ["sigs.k8s.io/release-utils/version.gitVersion"] = "v{version}",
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
        bins = { "cosign" },
        checks = {
            { "cosign", "version" },
            { "cosign", "verify", "--help" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            default_version = "3.1.7",
        },
        ["aarch64-macos"] = {
            default_version = "3.1.7",
        },
        ["x86_64-linux"] = {
            default_version = "3.1.7",
        },
    },
    versions = {
        ["3.1.6"] = {
            digests = {
                ["aarch64-linux"] = "ca0b3030158ab97ba6927c75f0586c3d2449651e95015890351174f6753da88d",
                ["aarch64-macos"] = "ca0b3030158ab97ba6927c75f0586c3d2449651e95015890351174f6753da88d",
                ["x86_64-linux"] = "ca0b3030158ab97ba6927c75f0586c3d2449651e95015890351174f6753da88d",
            },
        },
        ["3.1.7"] = {
            digests = {
                ["aarch64-linux"] = "e938433179f2aef9ae8a24cb26bdb06e75714d407795630e26122b9f97151b88",
                ["aarch64-macos"] = "e938433179f2aef9ae8a24cb26bdb06e75714d407795630e26122b9f97151b88",
                ["x86_64-linux"] = "e938433179f2aef9ae8a24cb26bdb06e75714d407795630e26122b9f97151b88",
            },
        },
    },
}
