return {
    name = "nook",
    description = "Minimal BSP tiling window manager for macOS",
    homepage = "https://github.com/tale/nook",
    recipe_maintainers = { "tale" },
    default_license = "MIT",
    upstream = {
        github = "tale/nook",
        repository_id = 1500346814,
        tag = "v{version}",
    },
    prebuilt = {
        github = "tale/nook",
        tag = "v{version}",
        asset = "nook-{tag}-aarch64-macos.zip",
    },
    outputs = {
        bins = {
            nook = "Nook.app/Contents/MacOS/nook",
        },
        apps = {
            ["Nook.app"] = "Nook.app",
        },
        checks = {
            { "nook", "--version" },
        },
    },
    platforms = {
        ["aarch64-macos"] = {
            default_version = "0.2.0",
        },
    },
    versions = {
        ["0.1.0"] = {
            digests = {
                ["aarch64-macos"] = "c2f582672972505366ec6ded27c30d2fc130f72e240c8d8b71bc5ef88b5a1052",
            },
            trees = {
                ["aarch64-macos"] = "c29547b98fa44c43a57bf87ad57b4ea5b735f2a329ee9d2529d41b147d7e7777",
            },
        },
        ["0.2.0"] = {
            digests = {
                ["aarch64-macos"] = "334742f64a5645437c038891ab5b5b7deef17b27c21b08d96175a4ba71e7aeb8",
            },
            trees = {
                ["aarch64-macos"] = "21c1581350472566a009047b038bb2b981d697c2994013a16b2ed93320e56e3a",
            },
        },
    },
}
