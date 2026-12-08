return {
    name = "gdu",
    description = "Analyze disk usage interactively",
    homepage = "https://github.com/dundee/gdu",
    recipe_maintainers = { "tale" },
    default_license = "MIT",
    upstream = {
        github = "dundee/gdu",
        repository_id = 122750502,
        tag = "v{version}",
    },
    source = {
        url = "https://codeload.github.com/dundee/gdu/tar.gz/refs/tags/{tag}",
        archive = "tar.gz",
        strip_prefix = "gdu-{version}",
    },
    build = {
        backend = "go",
        go = {
            binaries = {
                gdu = "./cmd/gdu",
            },
            variables = {
                ["github.com/dundee/gdu/v5/build.Version"] = "v{version}",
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
        bins = { "gdu" },
        checks = {
            { "gdu", "--version" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            default_version = "6.0.0",
        },
        ["aarch64-macos"] = {
            default_version = "6.0.0",
        },
        ["x86_64-linux"] = {
            default_version = "6.0.0",
        },
    },
    versions = {
        ["5.39.0"] = {
            digests = {
                ["aarch64-linux"] = "1ee1bfacb8771ba8bf094f0f8be31f2749066882a2f1f73360c664d82bba6e4a",
                ["aarch64-macos"] = "1ee1bfacb8771ba8bf094f0f8be31f2749066882a2f1f73360c664d82bba6e4a",
                ["x86_64-linux"] = "1ee1bfacb8771ba8bf094f0f8be31f2749066882a2f1f73360c664d82bba6e4a",
            },
        },
        ["6.0.0"] = {
            digests = {
                ["aarch64-linux"] = "ab421e606b95e22b92ad281259cc36a106c6daf315210543a0ac16e720c6f448",
                ["aarch64-macos"] = "ab421e606b95e22b92ad281259cc36a106c6daf315210543a0ac16e720c6f448",
                ["x86_64-linux"] = "ab421e606b95e22b92ad281259cc36a106c6daf315210543a0ac16e720c6f448",
            },
        },
    },
}
