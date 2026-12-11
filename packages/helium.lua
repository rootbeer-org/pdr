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
            default_version = "0.23.1.1",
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
            default_version = "0.23.1.1",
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
            default_version = "0.23.1.1",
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
        ["0.22.2.1"] = {
            digests = {
                ["aarch64-linux"] = "0b2c823f524971b11d7db3caaca1567d01896e55b3485e72edaddf34720d7889",
                ["aarch64-macos"] = "c3353aa936844613210203c947c3d315deb3255c78d09293141c447dd324c388",
                ["x86_64-linux"] = "f090c811253fd68bc7eb894b982a0be221d1701f77ed4b53f6146499af8bae04",
            },
            trees = {
                ["aarch64-macos"] = "21a5c4c71eecc102acbe3b3fc8a51ab03f686cdcd573cd4261af713424fd137d",
            },
        },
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
    },
}
