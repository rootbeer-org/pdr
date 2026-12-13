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
            default_version = "5.4.1",
        },
    },
    versions = {
        ["5.3.3"] = {
            digests = {
                ["aarch64-macos"] = "856cd8a0f5fa78d270aa9b71960789d58175e7c70df8de9ec5b6d267ee7eb1c9",
            },
            trees = {
                ["aarch64-macos"] = "5ef52e74a1ab657efd2150709e5d23ebb1d9bff02910a4b9cd942595aa3e7e35",
            },
        },
        ["5.4.1"] = {
            digests = {
                ["aarch64-macos"] = "1fc9a4b5d6622e93e3cecfffb37d7389c44e05d4c55a4872d62051b1db1c4030",
            },
            trees = {
                ["aarch64-macos"] = "deed97056f64c6e310497251cb2f1aa9403f6df18599d7907ef65b1cf2ff7b4d",
            },
        },
    },
}
