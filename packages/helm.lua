return {
    name = "helm",
    description = "Manage Kubernetes applications with charts",
    homepage = "https://helm.sh/",
    recipe_maintainers = { "tale" },
    default_license = "Apache-2.0",
    upstream = {
        github = "helm/helm",
        repository_id = 43723161,
        tag = "v{version}",
    },
    source = {
        url = "https://codeload.github.com/helm/helm/tar.gz/refs/tags/{tag}",
        archive = "tar.gz",
        strip_prefix = "helm-{version}",
    },
    build = {
        backend = "go",
        go = {
            binaries = {
                helm = "./cmd/helm",
            },
            variables = {
                ["helm.sh/helm/v4/internal/version.gitTreeState"] = "clean",
                ["helm.sh/helm/v4/internal/version.version"] = "v{version}",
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
        bins = { "helm" },
        checks = {
            { "helm", "version" },
            { "helm", "create", "--help" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            default_version = "4.3.3",
        },
        ["aarch64-macos"] = {
            default_version = "4.3.3",
        },
        ["x86_64-linux"] = {
            default_version = "4.3.3",
        },
    },
    versions = {
        ["4.3.2"] = {
            digests = {
                ["aarch64-linux"] = "7d848fa8880cca40f9548e46255d38e3e25259847fe81775c5a09af0c3dda2e1",
                ["aarch64-macos"] = "7d848fa8880cca40f9548e46255d38e3e25259847fe81775c5a09af0c3dda2e1",
                ["x86_64-linux"] = "7d848fa8880cca40f9548e46255d38e3e25259847fe81775c5a09af0c3dda2e1",
            },
        },
        ["4.3.3"] = {
            digests = {
                ["aarch64-linux"] = "f955a81b2716ae85bd373e324893952b087bcd0cdaa08a39fde10161eb528189",
                ["aarch64-macos"] = "f955a81b2716ae85bd373e324893952b087bcd0cdaa08a39fde10161eb528189",
                ["x86_64-linux"] = "f955a81b2716ae85bd373e324893952b087bcd0cdaa08a39fde10161eb528189",
            },
        },
    },
}
