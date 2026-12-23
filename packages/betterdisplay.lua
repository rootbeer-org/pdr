return {
    name = "betterdisplay",
    description = "Control display scaling, brightness, and virtual screens",
    homepage = "https://betterdisplay.pro/",
    recipe_maintainers = { "tale" },
    default_license = "LicenseRef-Proprietary",
    upstream = {
        github = "waydabber/BetterDisplay",
        repository_id = 420628737,
        tag = "v{version}",
    },
    prebuilt = {
        url = "https://github.com/waydabber/BetterDisplay/releases/download/v{version}/BetterDisplay-v{version}.dmg",
        install = "Dmg",
        mirror = true,
    },
    outputs = {
        apps = {
            ["BetterDisplay.app"] = { path = "BetterDisplay.app", updates = "self" },
        },
    },
    platforms = {
        ["aarch64-macos"] = {
            default_version = "5.4.2",
        },
    },
    versions = {
        ["5.4.1"] = {
            digests = {
                ["aarch64-macos"] = "1fc9a4b5d6622e93e3cecfffb37d7389c44e05d4c55a4872d62051b1db1c4030",
            },
            trees = {
                ["aarch64-macos"] = "deed97056f64c6e310497251cb2f1aa9403f6df18599d7907ef65b1cf2ff7b4d",
            },
        },
        ["5.4.2"] = {
            digests = {
                ["aarch64-macos"] = "b2589315a2d38751ec26c68cdc1ffec919c9fd0e3dc4ff5ee5de18f3594d34ba",
            },
            trees = {
                ["aarch64-macos"] = "9a6385410937020299ca6d7b0bf1c854f63e29ed4074a04e471e5a9392624c1e",
            },
        },
    },
}
