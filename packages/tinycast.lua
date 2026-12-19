return {
    name = "tinycast",
    description = "Launch apps, bind hotkeys, and browse clipboard history",
    homepage = "https://tinycast.dev",
    recipe_maintainers = { "tale" },
    default_license = "AGPL-3.0-or-later",
    upstream = {
        github = "abue-ammar/tinycast",
        repository_id = 1284153858,
        tag = "v{version}",
    },
    prebuilt = {
        url = "https://github.com/abue-ammar/tinycast/releases/download/v{version}/Tinycast-{version}.dmg",
        install = "Dmg",
        mirror = true,
    },
    outputs = {
        apps = {
            ["Tinycast.app"] = { path = "Tinycast.app", updates = "self" },
        },
    },
    platforms = {
        ["aarch64-macos"] = {
            default_version = "0.22.0",
        },
    },
    versions = {
        ["0.19.1"] = {
            digests = {
                ["aarch64-macos"] = "50f7c2aebf694f812835c1f5d365c7ba4bf834661214e6b8dca4698be4e62dcc",
            },
            trees = {
                ["aarch64-macos"] = "edb909acc6d8af01d4796ee036c21a1cd4e636021b424bd7d2206bffc1c80894",
            },
        },
        ["0.22.0"] = {
            digests = {
                ["aarch64-macos"] = "efa55575f1ae3dd80d7dbf5ace7bf10303ee3b1a1001ade8a02c9258a2c222f8",
            },
            trees = {
                ["aarch64-macos"] = "a6d1cbe5e173e0f587f171da02fafadf80025c61cf6393b054d049978b8a0b30",
            },
        },
    },
}
