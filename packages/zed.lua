return {
    name = "zed",
    description = "Code editor with built-in collaboration",
    homepage = "https://zed.dev/",
    recipe_maintainers = { "tale" },
    default_license = "GPL-3.0-or-later",
    upstream = {
        github = "zed-industries/zed",
        repository_id = 340547520,
        tag = "v{version}",
    },
    prebuilt = {
        github = "zed-industries/zed",
        tag = "v{version}",
        asset = "Zed-aarch64.dmg",
        mirror = true,
    },
    outputs = {
        bins = {
            zed = "Zed.app/Contents/MacOS/cli",
        },
        apps = {
            ["Zed.app"] = { path = "Zed.app", updates = "self" },
        },
        checks = {
            { "zed", "--version" },
        },
    },
    platforms = {
        ["aarch64-macos"] = {
            default_version = "1.33.0",
        },
    },
    versions = {
        ["1.32.0"] = {
            digests = {
                ["aarch64-macos"] = "93c3534a5947ad3064ea676ffeb36750e98397b0724c9819c8abb07dbb7ceaae",
            },
            trees = {
                ["aarch64-macos"] = "a31b311b563a061b192842d2c7cd583cc640425704745b168bc5dde18c5fe2ed",
            },
        },
        ["1.33.0"] = {
            digests = {
                ["aarch64-macos"] = "5d80497d046a802b9b9f418a35a3ff6ff31ccb691bcbba4328a8f0168e626938",
            },
            trees = {
                ["aarch64-macos"] = "2945e87f7d6b85d4a083790c0ae19c9cb8efbcf5d19b154b4c81a9cd144088b5",
            },
        },
    },
}
