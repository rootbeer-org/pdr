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
            default_version = "2.3.2",
        },
        ["aarch64-macos"] = {
            default_version = "2.3.2",
        },
        ["x86_64-linux"] = {
            default_version = "2.3.2",
        },
    },
    versions = {
        ["2.3.1"] = {
            digests = {
                ["aarch64-linux"] = "4e8d1a48f6b9a83693ce8c7c02b4eab84160a5c5483f9ed070a4d7a04899f074",
                ["aarch64-macos"] = "4e8d1a48f6b9a83693ce8c7c02b4eab84160a5c5483f9ed070a4d7a04899f074",
                ["x86_64-linux"] = "4e8d1a48f6b9a83693ce8c7c02b4eab84160a5c5483f9ed070a4d7a04899f074",
            },
        },
        ["2.3.2"] = {
            digests = {
                ["aarch64-linux"] = "bf5d73e74d0e6fdfe0590581f90c98eee5510960db1151221317fccbe8e8e267",
                ["aarch64-macos"] = "bf5d73e74d0e6fdfe0590581f90c98eee5510960db1151221317fccbe8e8e267",
                ["x86_64-linux"] = "bf5d73e74d0e6fdfe0590581f90c98eee5510960db1151221317fccbe8e8e267",
            },
        },
    },
}
