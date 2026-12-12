return {
    name = "modrinth",
    description = "Launch Minecraft and manage mods",
    homepage = "https://modrinth.com/app",
    recipe_maintainers = { "tale" },
    default_license = "GPL-3.0-only",
    upstream = {
        github = "modrinth/code",
        repository_id = 378744594,
        tag = "v{version}",
    },
    prebuilt = {
        url = "https://launcher-files.modrinth.com/versions/{version}/macos/Modrinth%20App_{version}_universal.dmg",
        install = "Dmg",
        mirror = true,
    },
    outputs = {
        apps = {
            ["Modrinth App.app"] = "Modrinth App.app",
        },
    },
    platforms = {
        ["aarch64-macos"] = {
            default_version = "0.24.2",
        },
    },
    versions = {
        ["0.23.5"] = {
            digests = {
                ["aarch64-macos"] = "2897dc8ce8ea734c7b3d883d66db2e9001a526ab14a88d30e57e5acfcc3b21e2",
            },
            trees = {
                ["aarch64-macos"] = "943faf594fbf51ba1b6eac91995779a820afcc0d5dd9fa254c29359d95e80015",
            },
        },
        ["0.24.2"] = {
            digests = {
                ["aarch64-macos"] = "8b1f1456e49a903c2c997e28915a3a1e9f3f3d0035f41baef77cdee131e516d5",
            },
            trees = {
                ["aarch64-macos"] = "8ada5a0348ec8d43106a7cb6d5d66fbe36127aa33cf495ba3e05d5f290f728b5",
            },
        },
    },
}
