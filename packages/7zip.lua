return {
    name = "7zip",
    aliases = { "7zz", "sevenzip" },
    description = "Pack and unpack archives in many formats",
    homepage = "https://www.7-zip.org",
    recipe_maintainers = { "tale" },
    default_license = "LGPL-2.1-or-later AND BSD-3-Clause AND BSD-2-Clause AND LicenseRef-unRAR-restriction",
    upstream = {
        github = "ip7z/7zip",
        repository_id = 466446150,
        tag = "{version}",
    },
    prebuilt = {
        github = "ip7z/7zip",
        tag = "{version}",
        asset = "7z{major}{minor}-{target}.tar.xz",
    },
    outputs = {
        bins = { "7zz" },
        checks = {
            { "7zz", "i" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            target = "linux-arm64",
            default_version = "26.07",
            outputs = {
                bins = { ["7zz"] = "7zzs" },
            },
        },
        ["aarch64-macos"] = {
            target = "mac",
            default_version = "26.07",
        },
        ["x86_64-linux"] = {
            target = "linux-x64",
            default_version = "26.07",
            outputs = {
                bins = { ["7zz"] = "7zzs" },
            },
        },
    },
    versions = {
        ["26.06"] = {
            digests = {
                ["aarch64-linux"] = "edcc408aacce77da5223728f2eceb5e9f6dc713b8a9df934ad21e2a7f7560627",
                ["aarch64-macos"] = "b6f17920b4240940461dac8ef4009891881ac44d2a5ead625ede2ec8472185dd",
                ["x86_64-linux"] = "2b539cf067b2ad48e1baa5093dbaa8818b73542d1222a0ffde9dc5f2922ea62e",
            },
        },
        ["26.07"] = {
            digests = {
                ["aarch64-linux"] = "0258c6db458e72ea7bdcf7537f5ea7a0668b6427dd87858aebec715a31d6149b",
                ["aarch64-macos"] = "c3278c141c50d4dbd3a6e884a88ef25802f1b64bdbdd49ee1525c180c58cf400",
                ["x86_64-linux"] = "727abe35ce156da6eb45c369467e2d10ca22939b647fe5c011745d9556a55615",
            },
            trees = {
                ["aarch64-linux"] = "a74f09444a1a7f70170eee9ab28fe4b975ad21c1649c51e85e5bf7b3db87435d",
                ["aarch64-macos"] = "6c3f7215b55e139a8bdeee004177f3e2e55e1a1ebde0b549df16118f34122d56",
                ["x86_64-linux"] = "cf273c421f8322fee7a4fb2cdbe3c15fcd1b8aa7ff3317513b4a273a13303174",
            },
        },
    },
}
