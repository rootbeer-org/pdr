return {
    name = "ko",
    description = "Build and deploy Go applications as container images",
    homepage = "https://ko.build/",
    recipe_maintainers = { "tale" },
    default_license = "Apache-2.0",
    upstream = {
        github = "ko-build/ko",
        repository_id = 177010499,
        tag = "v{version}",
    },
    source = {
        url = "https://codeload.github.com/ko-build/ko/tar.gz/refs/tags/{tag}",
        archive = "tar.gz",
        strip_prefix = "ko-{version}",
    },
    build = {
        backend = "go",
        go = {
            binaries = {
                ko = ".",
            },
            variables = {
                ["github.com/google/ko/pkg/commands.Version"] = "{version}",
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
        bins = { "ko" },
        checks = {
            { "ko", "version" },
            { "ko", "build", "--help" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            default_version = "0.19.2",
        },
        ["aarch64-macos"] = {
            default_version = "0.19.2",
        },
        ["x86_64-linux"] = {
            default_version = "0.19.2",
        },
    },
    versions = {
        ["0.19.1"] = {
            digests = {
                ["aarch64-linux"] = "7accc1f4ad074285086573b084387bef5871872ef16e3f292d5818a99e4feeae",
                ["aarch64-macos"] = "7accc1f4ad074285086573b084387bef5871872ef16e3f292d5818a99e4feeae",
                ["x86_64-linux"] = "7accc1f4ad074285086573b084387bef5871872ef16e3f292d5818a99e4feeae",
            },
            revision = 2,
        },
        ["0.19.2"] = {
            digests = {
                ["aarch64-linux"] = "fd032016f8f121f39908302e9bb5bb5e2458c894ea8eb0aa9fc1a440c3ca4eb0",
                ["aarch64-macos"] = "fd032016f8f121f39908302e9bb5bb5e2458c894ea8eb0aa9fc1a440c3ca4eb0",
                ["x86_64-linux"] = "fd032016f8f121f39908302e9bb5bb5e2458c894ea8eb0aa9fc1a440c3ca4eb0",
            },
        },
    },
}
