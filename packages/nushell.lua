return {
    name = "nushell",
    description = "Shell that pipes structured data instead of text",
    homepage = "https://www.nushell.sh/",
    recipe_maintainers = { "tale" },
    default_license = "MIT",
    upstream = {
        github = "nushell/nushell",
        repository_id = 186024298,
        tag = "{version}",
    },
    source = {
        url = "https://codeload.github.com/nushell/nushell/tar.gz/refs/tags/{tag}",
        archive = "tar.gz",
        strip_prefix = "nushell-{version}",
    },
    build = {
        backend = "rust",
        dependencies = {
            { package = "rust", kind = "build" },
        },
        rust = {
            packages = { "nu" },
        },
    },
    outputs = {
        bins = { "nu" },
        checks = {
            { "nu", "--version" },
            { "nu", "--no-config-file", "--commands", "[1 2 3] | math sum" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            default_version = "0.118.0",
        },
        ["aarch64-macos"] = {
            default_version = "0.118.0",
        },
        ["x86_64-linux"] = {
            default_version = "0.118.0",
        },
    },
    versions = {
        ["0.117.0"] = {
            digests = {
                ["aarch64-linux"] = "ccb5640f8f88b48787c946daf87a349972b939c2edbc5a3b4ca6fc0921bddd6b",
                ["aarch64-macos"] = "ccb5640f8f88b48787c946daf87a349972b939c2edbc5a3b4ca6fc0921bddd6b",
                ["x86_64-linux"] = "ccb5640f8f88b48787c946daf87a349972b939c2edbc5a3b4ca6fc0921bddd6b",
            },
        },
        ["0.118.0"] = {
            digests = {
                ["aarch64-linux"] = "0f9513a044e75503b6b34302f12812886d95d260febd4e0c2bbff0060bfb544b",
                ["aarch64-macos"] = "0f9513a044e75503b6b34302f12812886d95d260febd4e0c2bbff0060bfb544b",
                ["x86_64-linux"] = "0f9513a044e75503b6b34302f12812886d95d260febd4e0c2bbff0060bfb544b",
            },
        },
    },
}
