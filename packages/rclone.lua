return {
    name = "rclone",
    description = "Sync files to and from cloud storage",
    homepage = "https://rclone.org/",
    recipe_maintainers = { "tale" },
    default_license = "MIT",
    upstream = {
        github = "rclone/rclone",
        repository_id = 17803236,
        tag = "v{version}",
    },
    source = {
        url = "https://codeload.github.com/rclone/rclone/tar.gz/refs/tags/{tag}",
        archive = "tar.gz",
        strip_prefix = "rclone-{version}",
    },
    build = {
        backend = "go",
        go = {
            binaries = {
                rclone = ".",
            },
            variables = {
                ["github.com/rclone/rclone/fs.Version"] = "v{version}",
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
        bins = { "rclone" },
        checks = {
            { "rclone", "version" },
            { "rclone", "help", "backends" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            default_version = "1.76.1",
        },
        ["aarch64-macos"] = {
            default_version = "1.76.1",
        },
        ["x86_64-linux"] = {
            default_version = "1.76.1",
        },
    },
    versions = {
        ["1.76.0"] = {
            digests = {
                ["aarch64-linux"] = "8cb7e5d576fe9a3aef8b1a0785e2ffc6c1953f8ed109f42000b0b86718f6628b",
                ["aarch64-macos"] = "8cb7e5d576fe9a3aef8b1a0785e2ffc6c1953f8ed109f42000b0b86718f6628b",
                ["x86_64-linux"] = "8cb7e5d576fe9a3aef8b1a0785e2ffc6c1953f8ed109f42000b0b86718f6628b",
            },
        },
        ["1.76.1"] = {
            digests = {
                ["aarch64-linux"] = "5fc4291ed3323bf39ea073b030b02afecf0b016d9e465b66d59f03781877cdaf",
                ["aarch64-macos"] = "5fc4291ed3323bf39ea073b030b02afecf0b016d9e465b66d59f03781877cdaf",
                ["x86_64-linux"] = "5fc4291ed3323bf39ea073b030b02afecf0b016d9e465b66d59f03781877cdaf",
            },
        },
    },
}
