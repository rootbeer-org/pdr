return {
    name = "jj",
    aliases = { "jujutsu" },
    description = "Git-compatible version control system",
    homepage = "https://jj-vcs.github.io/jj/",
    recipe_maintainers = { "tale" },
    default_license = "Apache-2.0",
    upstream = {
        github = "jj-vcs/jj",
        repository_id = 322484700,
        tag = "v{version}",
    },
    source = {
        url = "https://codeload.github.com/jj-vcs/jj/tar.gz/refs/tags/{tag}",
        archive = "tar.gz",
        strip_prefix = "jj-{version}",
    },
    build = {
        backend = "rust",
        dependencies = {
            { package = "rust", kind = "build" },
        },
        rust = {
            packages = { "jj-cli" },
        },
    },
    outputs = {
        bins = { "jj" },
        checks = {
            { "jj", "--version" },
            { "jj", "help", "--keyword", "revsets" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            default_version = "0.48.0",
        },
        ["aarch64-macos"] = {
            default_version = "0.48.0",
        },
        ["x86_64-linux"] = {
            default_version = "0.48.0",
        },
    },
    versions = {
        ["0.47.1"] = {
            digests = {
                ["aarch64-linux"] = "838fb5ddbf474ccee6639ce68835cedf88c8285b5c812599c56688286fb0b7a6",
                ["aarch64-macos"] = "838fb5ddbf474ccee6639ce68835cedf88c8285b5c812599c56688286fb0b7a6",
                ["x86_64-linux"] = "838fb5ddbf474ccee6639ce68835cedf88c8285b5c812599c56688286fb0b7a6",
            },
        },
        ["0.48.0"] = {
            digests = {
                ["aarch64-linux"] = "2d93a81fdec6ea90e40dc50f781bbdab0b91cfbf47724b37ffdfec23f8b71a52",
                ["aarch64-macos"] = "2d93a81fdec6ea90e40dc50f781bbdab0b91cfbf47724b37ffdfec23f8b71a52",
                ["x86_64-linux"] = "2d93a81fdec6ea90e40dc50f781bbdab0b91cfbf47724b37ffdfec23f8b71a52",
            },
        },
    },
}
