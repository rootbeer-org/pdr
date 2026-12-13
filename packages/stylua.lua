return {
    name = "stylua",
    description = "Format Lua and Luau source code",
    homepage = "https://github.com/JohnnyMorganz/StyLua",
    recipe_maintainers = { "tale" },
    default_license = "MPL-2.0",
    upstream = {
        github = "JohnnyMorganz/StyLua",
        repository_id = 321792527,
        tag = "v{version}",
    },
    prebuilt = {
        github = "JohnnyMorganz/StyLua",
        tag = "v{version}",
        asset = "stylua-{target}.zip",
    },
    outputs = {
        bins = { "stylua" },
        checks = {
            { "stylua", "--version" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            target = "linux-aarch64-musl",
            default_version = "2.7.0",
        },
        ["aarch64-macos"] = {
            target = "macos-aarch64",
            default_version = "2.7.0",
        },
        ["x86_64-linux"] = {
            target = "linux-x86_64-musl",
            default_version = "2.7.0",
        },
    },
    versions = {
        ["2.6.0"] = {
            digests = {
                ["aarch64-linux"] = "278495597e3827417f3af7b9ad38011ad4a5ec725503553160ab69b7301059bb",
                ["aarch64-macos"] = "dab9b66d340ca5ffc8225211f1dcf89b84783e09b8cbec8c518497eba81f3c42",
                ["x86_64-linux"] = "48ee7db28346f96f4bd545e190ab080a88a7b5a664e97649cf5d5c60426f402d",
            },
            trees = {
                ["aarch64-linux"] = "dc5fe94c88214f6e3869f7d796185b8f43a92467ee17cdaafe01c970007b8371",
                ["aarch64-macos"] = "71673657d290a11c25112a1f683b975356b6568c37552f652a5cba17abb98890",
                ["x86_64-linux"] = "a7c9d46be7774d042901a6fdedefabca9e8e48328a133003a07ff63525fd1c4f",
            },
        },
        ["2.7.0"] = {
            digests = {
                ["aarch64-linux"] = "04c0c2d6a92a1eed9cdde7062bf3c117001f763cd98385e06757b7efd3a86c5c",
                ["aarch64-macos"] = "34490cc709eecb943296cd4604580a723d875d456a61cf7403875bfd49e486dc",
                ["x86_64-linux"] = "aabe53d02e8f13a8a105a4d440f0352cb6eb4f22989f337c79bc5ef659277856",
            },
            trees = {
                ["aarch64-linux"] = "dafeadbcfd48d46a4132b25bf95e2293dca6492f0ffca7b3a58a4e01c6e1a702",
                ["aarch64-macos"] = "7321de1bcf90648c38e67ec50b6bc3638ecaa91635fc1d6b435c71610decf3e9",
                ["x86_64-linux"] = "77250b78f608569a97cbe67866ca3a169c86c7f8aa8edaa9b1bde829cc622a64",
            },
        },
    },
}
