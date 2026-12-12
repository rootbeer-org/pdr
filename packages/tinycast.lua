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
            default_version = "0.19.1",
        },
    },
    versions = {
        ["0.12.15"] = {
            digests = {
                ["aarch64-macos"] = "e9915ddb7b8339428664e22c5ae1d16b506bb4baf7f71d496c37db06e7f44589",
            },
            trees = {
                ["aarch64-macos"] = "6fc781ce175bd1589a3002b0d41c6839a604334b996bf6b205f7fbf0e128e5e3",
            },
        },
        ["0.19.1"] = {
            digests = {
                ["aarch64-macos"] = "50f7c2aebf694f812835c1f5d365c7ba4bf834661214e6b8dca4698be4e62dcc",
            },
            trees = {
                ["aarch64-macos"] = "edb909acc6d8af01d4796ee036c21a1cd4e636021b424bd7d2206bffc1c80894",
            },
        },
    },
}
