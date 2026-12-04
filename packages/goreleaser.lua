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
            default_version = "2.20.4",
        },
        ["aarch64-macos"] = {
            default_version = "2.20.4",
        },
        ["x86_64-linux"] = {
            default_version = "2.20.4",
        },
    },
    versions = {
        ["2.20.3"] = {
            digests = {
                ["aarch64-linux"] = "fadad66017a322e36d9bef5d70ad5c37d7239db28dc84b5f79590572471d1091",
                ["aarch64-macos"] = "fadad66017a322e36d9bef5d70ad5c37d7239db28dc84b5f79590572471d1091",
                ["x86_64-linux"] = "fadad66017a322e36d9bef5d70ad5c37d7239db28dc84b5f79590572471d1091",
            },
        },
        ["2.20.4"] = {
            digests = {
                ["aarch64-linux"] = "cb60343f1c7b3e901a152b376768c9efcfd92da355215fc901f57fa3b6684f3b",
                ["aarch64-macos"] = "cb60343f1c7b3e901a152b376768c9efcfd92da355215fc901f57fa3b6684f3b",
                ["x86_64-linux"] = "cb60343f1c7b3e901a152b376768c9efcfd92da355215fc901f57fa3b6684f3b",
            },
        },
    },
}
