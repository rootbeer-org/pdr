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
            default_version = "5.4.3",
        },
    },
    versions = {
        ["5.4.2"] = {
            digests = {
                ["aarch64-macos"] = "b2589315a2d38751ec26c68cdc1ffec919c9fd0e3dc4ff5ee5de18f3594d34ba",
            },
            trees = {
                ["aarch64-macos"] = "9a6385410937020299ca6d7b0bf1c854f63e29ed4074a04e471e5a9392624c1e",
            },
        },
        ["5.4.3"] = {
            digests = {
                ["aarch64-macos"] = "ebe1a0106aeb6cd78ad3ceeccdb76db1f0cfeb3e90f5153afa866a24e29a71e4",
            },
            trees = {
                ["aarch64-macos"] = "322c244ff8d8fc2c7413054506e720a490a107a938744cf850ebc921d2a542d6",
            },
        },
    },
}
