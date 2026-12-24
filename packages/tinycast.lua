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
            default_version = "0.23.0",
        },
    },
    versions = {
        ["0.22.0"] = {
            digests = {
                ["aarch64-macos"] = "efa55575f1ae3dd80d7dbf5ace7bf10303ee3b1a1001ade8a02c9258a2c222f8",
            },
            trees = {
                ["aarch64-macos"] = "a6d1cbe5e173e0f587f171da02fafadf80025c61cf6393b054d049978b8a0b30",
            },
        },
        ["0.23.0"] = {
            digests = {
                ["aarch64-macos"] = "c562ec88b7f745de900c42267207768c66e0266cdb6c7357eaca088fbd6c00fd",
            },
            trees = {
                ["aarch64-macos"] = "63ae214bd4b5755ce93328627675d64927b29253d8be260af63a298fe3b68489",
            },
        },
    },
}
