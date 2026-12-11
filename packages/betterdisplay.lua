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
            default_version = "5.3.3",
        },
    },
    versions = {
        ["5.2.1"] = {
            digests = {
                ["aarch64-macos"] = "b61f6f16d536a8eb98f3f6873faa65b0f8c8d8c03f5ad314f2addf630061710c",
            },
            trees = {
                ["aarch64-macos"] = "2be2fdf79a3240690e9671734100b08b73925de115d494c2809b95f734ef7857",
            },
        },
        ["5.3.3"] = {
            digests = {
                ["aarch64-macos"] = "856cd8a0f5fa78d270aa9b71960789d58175e7c70df8de9ec5b6d267ee7eb1c9",
            },
            trees = {
                ["aarch64-macos"] = "5ef52e74a1ab657efd2150709e5d23ebb1d9bff02910a4b9cd942595aa3e7e35",
            },
        },
    },
}
