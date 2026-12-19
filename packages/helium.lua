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
            default_version = "0.23.4.1",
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
            default_version = "0.23.4.1",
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
            default_version = "0.23.4.1",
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
        ["0.23.4.1"] = {
            digests = {
                ["aarch64-linux"] = "20ee7e574f5e4f8ca475f22d32fb5cef9c3136c5132ba36f09543c004156d9b4",
                ["aarch64-macos"] = "58cfa73de95d0a0ee843680797baa93819bd82e33dff40a266162f550ef85337",
                ["x86_64-linux"] = "e99477eafdd4e6979c5cdc69651cca6a90468bd87b83c3e078a3ba295a03699b",
            },
            trees = {
                ["aarch64-macos"] = "5b1517a5a318282a6288ed3f4315fba0d43a759d2d7aed2ce94e5252093d513f",
            },
        },
    },
}
