return {
    name = "dufs",
    description = "Serve and share files over HTTP",
    homepage = "https://github.com/sigoden/dufs",
    recipe_maintainers = { "tale" },
    default_license = "MIT OR Apache-2.0",
    upstream = {
        github = "sigoden/dufs",
        repository_id = 496605552,
        tag = "v{version}",
    },
    outputs = {
        bins = { "dufs" },
        checks = {
            { "dufs", "--version" },
            { "dufs", "--help" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            target = "aarch64-unknown-linux-musl",
            default_version = "0.49.0",
            prebuilt = {
                github = "sigoden/dufs",
                tag = "v{version}",
                asset = "dufs-{tag}-{target}.tar.gz",
            },
        },
        ["aarch64-macos"] = {
            default_version = "0.49.0",
            source = {
                url = "https://codeload.github.com/sigoden/dufs/tar.gz/refs/tags/{tag}",
                archive = "tar.gz",
                strip_prefix = "dufs-{version}",
            },
            build = {
                backend = "rust",
                dependencies = {
                    { package = "rust", kind = "build" },
                },
                rust = {
                    packages = { "dufs" },
                },
            },
        },
        ["x86_64-linux"] = {
            target = "x86_64-unknown-linux-musl",
            default_version = "0.49.0",
            prebuilt = {
                github = "sigoden/dufs",
                tag = "v{version}",
                asset = "dufs-{tag}-{target}.tar.gz",
            },
        },
    },
    versions = {
        ["0.48.0"] = {
            digests = {
                ["aarch64-linux"] = "582e522d84c0570b4f61b5eeeab6cbc85cedc08929c8209329db0bfc39aa59c8",
                ["aarch64-macos"] = "c13a4df0ad3aa08929a40fc9538885694e75963fe8a84281ff0acf0fe517eafe",
                ["x86_64-linux"] = "a767f6fe118d61e73cffdf32108d9a9688d4f3286ed215c4e32ed4ceb71b20be",
            },
            trees = {
                ["aarch64-linux"] = "53c8269fc2016bb607ccc794e46f9841d28dd0eff23ff21b2d9001c8208f4756",
                ["x86_64-linux"] = "f6ab9ca87d8dcdb23b48ee389e39e7b11860d47c8b7cd0fc737269a2a670f583",
            },
        },
        ["0.49.0"] = {
            digests = {
                ["aarch64-linux"] = "22b24199fd12eb28e9d80ffc889751c6fa2c718ce420c71550a297baed94197d",
                ["aarch64-macos"] = "9efc7aeb1ac218141b2a2c08bd13e474c56bc3cef3eddc53644a93b56b6bc6ed",
                ["x86_64-linux"] = "2d86e3ea13391e123be73490f1e8c705bdda7b3de81c5c8f4231fc8bf0b72638",
            },
            trees = {
                ["aarch64-linux"] = "5a6bf247af616788bcbd994400c0328db582fd7391a2e7d898f78233ecbd64f4",
                ["x86_64-linux"] = "e46fbaef48a805383ed288ad5fd0ee9b64fdac31f34537b34a26893a03b8c958",
            },
        },
    },
}
