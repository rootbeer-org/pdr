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
            default_version = "0.25.0",
        },
    },
    versions = {
        ["0.24.2"] = {
            digests = {
                ["aarch64-macos"] = "8b1f1456e49a903c2c997e28915a3a1e9f3f3d0035f41baef77cdee131e516d5",
            },
            trees = {
                ["aarch64-macos"] = "8ada5a0348ec8d43106a7cb6d5d66fbe36127aa33cf495ba3e05d5f290f728b5",
            },
        },
        ["0.25.0"] = {
            digests = {
                ["aarch64-macos"] = "cfe34e4f0fb30bb67afd6520d2925d7fd074b0c48be6ee84e7be9100c60bed6c",
            },
            trees = {
                ["aarch64-macos"] = "9629012edff1ef14db494623f96252b84bfd4de1c5576d041455fac4bdcc4a2e",
            },
        },
    },
}
