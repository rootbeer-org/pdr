return {
    name = "skaffold",
    description = "Build and deploy applications during Kubernetes development",
    homepage = "https://skaffold.dev/",
    recipe_maintainers = { "tale" },
    default_license = "Apache-2.0",
    upstream = {
        github = "GoogleContainerTools/skaffold",
        repository_id = 118654121,
        tag = "v{version}",
    },
    source = {
        url = "https://codeload.github.com/GoogleContainerTools/skaffold/tar.gz/refs/tags/{tag}",
        archive = "tar.gz",
        strip_prefix = "skaffold-{version}",
    },
    build = {
        backend = "go",
        go = {
            binaries = {
                skaffold = "./cmd/skaffold",
            },
            tags = { "timetzdata", "release" },
            variables = {
                ["github.com/GoogleContainerTools/skaffold/v2/pkg/skaffold/version.version"] = "v{version}",
            },
            cgo = true,
        },
        dependencies = {
            {
                package = "go",
                kind = "build",
            },
        },
    },
    outputs = {
        bins = { "skaffold" },
        checks = {
            { "skaffold", "version" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            default_version = "2.26.0",
        },
        ["aarch64-macos"] = {
            default_version = "2.26.0",
        },
        ["x86_64-linux"] = {
            default_version = "2.26.0",
        },
    },
    versions = {
        ["2.25.0"] = {
            digests = {
                ["aarch64-linux"] = "23290d3ef180391b9c248e11d15a63d5434c1522597600c843de1316507aa751",
                ["aarch64-macos"] = "23290d3ef180391b9c248e11d15a63d5434c1522597600c843de1316507aa751",
                ["x86_64-linux"] = "23290d3ef180391b9c248e11d15a63d5434c1522597600c843de1316507aa751",
            },
            revision = 3,
        },
        ["2.26.0"] = {
            digests = {
                ["aarch64-linux"] = "ddc4043e613e13cad04c891ff16d3db9cd33929e2e5c6595b9dec41440979910",
                ["aarch64-macos"] = "ddc4043e613e13cad04c891ff16d3db9cd33929e2e5c6595b9dec41440979910",
                ["x86_64-linux"] = "ddc4043e613e13cad04c891ff16d3db9cd33929e2e5c6595b9dec41440979910",
            },
        },
    },
}
