return {
    name = "goreleaser",
    description = "Build and package software releases",
    homepage = "https://goreleaser.com/",
    recipe_maintainers = { "tale" },
    default_license = "MIT",
    upstream = {
        github = "goreleaser/goreleaser",
        repository_id = 77071454,
        tag = "v{version}",
    },
    source = {
        url = "https://codeload.github.com/goreleaser/goreleaser/tar.gz/refs/tags/{tag}",
        archive = "tar.gz",
        strip_prefix = "goreleaser-{version}",
    },
    build = {
        backend = "go",
        go = {
            binaries = {
                goreleaser = ".",
            },
            variables = {
                ["main.builtBy"] = "Rootbeer",
                ["main.version"] = "{version}",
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
        bins = { "goreleaser" },
        checks = {
            { "goreleaser", "--version" },
            { "goreleaser", "build", "--help" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            default_version = "2.20.6",
        },
        ["aarch64-macos"] = {
            default_version = "2.20.6",
        },
        ["x86_64-linux"] = {
            default_version = "2.20.6",
        },
    },
    versions = {
        ["2.20.5"] = {
            digests = {
                ["aarch64-linux"] = "11a412cfa4e097f3343c13e8bf213ae1ff5b835432d1528a13d9f9e00e8ef709",
                ["aarch64-macos"] = "11a412cfa4e097f3343c13e8bf213ae1ff5b835432d1528a13d9f9e00e8ef709",
                ["x86_64-linux"] = "11a412cfa4e097f3343c13e8bf213ae1ff5b835432d1528a13d9f9e00e8ef709",
            },
        },
        ["2.20.6"] = {
            digests = {
                ["aarch64-linux"] = "3b9d1a62a028b7ef2e8b38b9afa03cbafdfbc26b8d649b38adf270c481cc17d0",
                ["aarch64-macos"] = "3b9d1a62a028b7ef2e8b38b9afa03cbafdfbc26b8d649b38adf270c481cc17d0",
                ["x86_64-linux"] = "3b9d1a62a028b7ef2e8b38b9afa03cbafdfbc26b8d649b38adf270c481cc17d0",
            },
        },
    },
}
