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
            default_version = "2.3.3",
        },
        ["aarch64-macos"] = {
            default_version = "2.3.3",
        },
        ["x86_64-linux"] = {
            default_version = "2.3.3",
        },
    },
    versions = {
        ["2.3.2"] = {
            digests = {
                ["aarch64-linux"] = "bf5d73e74d0e6fdfe0590581f90c98eee5510960db1151221317fccbe8e8e267",
                ["aarch64-macos"] = "bf5d73e74d0e6fdfe0590581f90c98eee5510960db1151221317fccbe8e8e267",
                ["x86_64-linux"] = "bf5d73e74d0e6fdfe0590581f90c98eee5510960db1151221317fccbe8e8e267",
            },
        },
        ["2.3.3"] = {
            digests = {
                ["aarch64-linux"] = "e5dfe418bcacd852bdeb2f2b77a550650043c18f20232d4d192e3c7c3d982173",
                ["aarch64-macos"] = "e5dfe418bcacd852bdeb2f2b77a550650043c18f20232d4d192e3c7c3d982173",
                ["x86_64-linux"] = "e5dfe418bcacd852bdeb2f2b77a550650043c18f20232d4d192e3c7c3d982173",
            },
        },
    },
}
