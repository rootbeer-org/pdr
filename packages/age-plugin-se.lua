return {
    name = "age-plugin-se",
    description = "Keep age identities in the Secure Enclave",
    homepage = "https://github.com/remko/age-plugin-se",
    recipe_maintainers = { "tale" },
    default_license = "MIT",
    upstream = {
        github = "remko/age-plugin-se",
        repository_id = 586972173,
        tag = "v{version}",
    },
    -- TODO: Build from source once the store has a Swift toolchain.
    prebuilt = {
        github = "remko/age-plugin-se",
        tag = "v{version}",
        asset = "age-plugin-se-v{version}-macos.zip",
    },
    -- Upstream builds for macOS 26 and CI runs macOS 15, so nothing here runs it.
    outputs = {
        bins = { "age-plugin-se" },
    },
    platforms = {
        ["aarch64-macos"] = {
            default_version = "0.3.0",
        },
    },
    versions = {
        ["0.2.1"] = {
            digests = {
                ["aarch64-macos"] = "d88104198f99441ce4b699227eacdb6e72ab67c65b2a31273aa3ccc96ef81f47",
            },
            trees = {
                ["aarch64-macos"] = "c7d40c03089b341892aa110a7d84af364bd087f04a3c6d7b90a66b20d3bb2b8d",
            },
        },
        ["0.3.0"] = {
            digests = {
                ["aarch64-macos"] = "c1950c6804d76ba8d7ea28bc935f56dedb6d38c4f99dd57998d3d07027e52df9",
            },
            trees = {
                ["aarch64-macos"] = "69b702115d780df2c0b34284e3ac2b6ddde829d491f56ec02520823ab4944663",
            },
        },
    },
}
