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
            default_version = "0.25.1",
        },
    },
    versions = {
        ["0.25.0"] = {
            digests = {
                ["aarch64-macos"] = "cfe34e4f0fb30bb67afd6520d2925d7fd074b0c48be6ee84e7be9100c60bed6c",
            },
            trees = {
                ["aarch64-macos"] = "9629012edff1ef14db494623f96252b84bfd4de1c5576d041455fac4bdcc4a2e",
            },
        },
        ["0.25.1"] = {
            digests = {
                ["aarch64-macos"] = "c774a276b63385e77ba914ed9c2ad213d654881892a57b0895eed86841c31bc9",
            },
            trees = {
                ["aarch64-macos"] = "c106505cd40f7224e6ceb12078d7386ed5696451bcca95531ffb3765170ab200",
            },
        },
    },
}
