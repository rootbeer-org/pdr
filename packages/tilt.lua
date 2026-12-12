return {
    name = "tilt",
    description = "Develop applications running in Kubernetes",
    homepage = "https://tilt.dev",
    recipe_maintainers = { "tale" },
    default_license = "Apache-2.0",
    upstream = {
        github = "tilt-dev/tilt",
        repository_id = 143896900,
        tag = "v{version}",
    },
    prebuilt = {
        github = "tilt-dev/tilt",
        tag = "v{version}",
        asset = "tilt.{version}.{target}.tar.gz",
    },
    outputs = {
        bins = { "tilt" },
        checks = {
            { "tilt", "version" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            target = "linux.arm64",
            default_version = "0.38.0",
        },
        ["aarch64-macos"] = {
            target = "mac.arm64",
            default_version = "0.38.0",
        },
        ["x86_64-linux"] = {
            target = "linux.x86_64",
            default_version = "0.38.0",
        },
    },
    versions = {
        ["0.37.9"] = {
            digests = {
                ["aarch64-linux"] = "fb180544da945f346757eb64e12f23f5105a6b0ed67846845057861c99cb8d23",
                ["aarch64-macos"] = "b3a3ad44f6c2d92abb49191a2e0dfa16dd1d84a367c97d83074e46af347a0426",
                ["x86_64-linux"] = "e70bb856b8e1cddb249b1e4231c1b1edca1f78167415effbdc9a1e893b6b9a19",
            },
        },
        ["0.38.0"] = {
            digests = {
                ["aarch64-linux"] = "73d77eb5f1a3e7677006c2e624c0373585840d306c4c0f84d5d054c174306952",
                ["aarch64-macos"] = "593af4077e82f6bebdce0a4ab2aef6b809f1c4103993b6b0bd561b013be6b7e3",
                ["x86_64-linux"] = "678bb3fbe9fe4ce6a62f67fd7c560cdc661b324a72e82cfd57e2e9b20ff03261",
            },
            trees = {
                ["aarch64-linux"] = "dccd403296c669345a61201d6264c4afbc51d4a82a26d19a4c8b24717efb1dbd",
                ["aarch64-macos"] = "5d10cfe4a050346a7c63c5b7fe9256f44ce55447cf755249c3ab68ad72e6a924",
                ["x86_64-linux"] = "dc5f0d454152cc121914bc9f5471876f8cf16fcfced870937e54b1656014778c",
            },
        },
    },
}
