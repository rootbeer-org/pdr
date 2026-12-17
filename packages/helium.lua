return {
    name = "helium",
    aliases = { "helium-browser" },
    description = "Privacy-focused web browser based on Chromium",
    homepage = "https://helium.computer",
    recipe_maintainers = { "tale" },
    default_license = "GPL-3.0-only",
    platforms = {
        ["aarch64-linux"] = {
            target = "arm64",
            default_version = "0.23.3.1",
            upstream = {
                github = "imputnet/helium-linux",
                repository_id = 1043354934,
            },
            prebuilt = {
                github = "imputnet/helium-linux",
                tag = "{version}",
                asset = "helium-{tag}-{target}.AppImage",
            },
            outputs = {
                bins = { "helium" },
                checks = {
                    { "helium", "--appimage-version" },
                    { "helium", "--appimage-extract", "opt/helium/helium" },
                },
            },
        },
        ["aarch64-macos"] = {
            default_version = "0.23.3.1",
            upstream = {
                github = "imputnet/helium-macos",
                repository_id = 933200785,
            },
            prebuilt = {
                github = "imputnet/helium-macos",
                tag = "{version}",
                asset = "helium_{version}_arm64-macos.dmg",
                mirror = true,
            },
            outputs = {
                apps = {
                    ["Helium.app"] = { path = "Helium.app", updates = "self" },
                },
                host = { "/bin/bash" },
            },
        },
        ["x86_64-linux"] = {
            target = "x86_64",
            default_version = "0.23.3.1",
            upstream = {
                github = "imputnet/helium-linux",
                repository_id = 1043354934,
            },
            prebuilt = {
                github = "imputnet/helium-linux",
                tag = "{version}",
                asset = "helium-{tag}-{target}.AppImage",
            },
            outputs = {
                bins = { "helium" },
                checks = {
                    { "helium", "--appimage-version" },
                    { "helium", "--appimage-extract", "opt/helium/helium" },
                },
            },
        },
    },
    versions = {
        ["0.23.1.1"] = {
            digests = {
                ["aarch64-linux"] = "d1b9987e355ebf7d6b4593907282feb50e04dd21096f9235911d338b5a7edf58",
                ["aarch64-macos"] = "acc5985fa2d15dc6f9605aa994259c58f63f844dbee126b3fdbb1f459c847255",
                ["x86_64-linux"] = "c278b105f170841402546022cd4c135d7cb17ec6df2e12bda2570771fc0cb0b6",
            },
            trees = {
                ["aarch64-macos"] = "2b17cf7b5e6d7db3cd9e5921e5ab1c36e07e45ff6f49d64555b50539346ef09d",
            },
        },
        ["0.23.3.1"] = {
            digests = {
                ["aarch64-linux"] = "9e6fe2bc6bd844d45e23f85534132ccfea6150d64e92a939fa6cda5be04f26a3",
                ["aarch64-macos"] = "25379b7dbb9165b1a64bfb14387316b8562af947b1b7fea3413bbaf7b42e43a9",
                ["x86_64-linux"] = "d97c5f731d35ef1ec5d52ef0d5c12bc7c14590c82f59c2997591bc10a64eb7b4",
            },
            trees = {
                ["aarch64-macos"] = "012012b69c42dd0785d8317da4328eda447b53577cd9fded979062d861a72d75",
            },
        },
    },
}
