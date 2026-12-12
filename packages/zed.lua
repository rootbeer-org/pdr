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
            default_version = "1.32.0",
        },
    },
    versions = {
        ["1.29.3"] = {
            digests = {
                ["aarch64-macos"] = "b692c9effdfcec874c47f56c3b27df069a63c6b3d23ecd070ffec9238a708bb8",
            },
            trees = {
                ["aarch64-macos"] = "f1f92aee15e7aa54d7106eeb3637640e49e8dd42171c7d3793c7f8b7a600eb62",
            },
        },
        ["1.32.0"] = {
            digests = {
                ["aarch64-macos"] = "93c3534a5947ad3064ea676ffeb36750e98397b0724c9819c8abb07dbb7ceaae",
            },
            trees = {
                ["aarch64-macos"] = "a31b311b563a061b192842d2c7cd583cc640425704745b168bc5dde18c5fe2ed",
            },
        },
    },
}
