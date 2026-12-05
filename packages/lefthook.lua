return {
    name = "lefthook",
    description = "Manage Git hooks",
    homepage = "https://lefthook.dev",
    recipe_maintainers = { "tale" },
    default_license = "MIT",
    upstream = {
        github = "evilmartians/lefthook",
        repository_id = 169250119,
        tag = "v{version}",
    },
    source = {
        url = "https://codeload.github.com/evilmartians/lefthook/tar.gz/refs/tags/{tag}",
        archive = "tar.gz",
        strip_prefix = "lefthook-{version}",
    },
    build = {
        backend = "go",
        go = {
            binaries = {
                lefthook = ".",
            },
            tags = { "no_self_update" },
        },
        dependencies = {
            {
                package = "go",
                kind = "build",
            },
        },
    },
    outputs = {
        bins = { "lefthook" },
        checks = {
            { "lefthook", "version" },
            { "lefthook", "help" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            default_version = "2.3.1",
        },
        ["aarch64-macos"] = {
            default_version = "2.3.1",
        },
        ["x86_64-linux"] = {
            default_version = "2.3.1",
        },
    },
    versions = {
        ["2.2.4"] = {
            digests = {
                ["aarch64-linux"] = "40a8ee5ea59e8d21ce18a6941cb79d1bef1a9b51d73a42ae6f1945765d9cadcc",
                ["aarch64-macos"] = "40a8ee5ea59e8d21ce18a6941cb79d1bef1a9b51d73a42ae6f1945765d9cadcc",
                ["x86_64-linux"] = "40a8ee5ea59e8d21ce18a6941cb79d1bef1a9b51d73a42ae6f1945765d9cadcc",
            },
        },
        ["2.3.1"] = {
            digests = {
                ["aarch64-linux"] = "4e8d1a48f6b9a83693ce8c7c02b4eab84160a5c5483f9ed070a4d7a04899f074",
                ["aarch64-macos"] = "4e8d1a48f6b9a83693ce8c7c02b4eab84160a5c5483f9ed070a4d7a04899f074",
                ["x86_64-linux"] = "4e8d1a48f6b9a83693ce8c7c02b4eab84160a5c5483f9ed070a4d7a04899f074",
            },
        },
    },
}
