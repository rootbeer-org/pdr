return {
    name = "bobrwm",
    description = "Tiling window manager for macOS",
    homepage = "https://github.com/bobrwm/bobrwm",
    recipe_maintainers = { "tale" },
    default_license = "MIT",
    upstream = {
        github = "bobrwm/bobrwm",
        repository_id = 999844138,
        rolling = { tag = "tip", version = "0.1.0-main" },
        automerge = true,
    },
    prebuilt = {
        github = "bobrwm/bobrwm",
        tag = "tip",
        asset = "bobrwm-tip-{commit}-aarch64-macos.zip",
        mirror = true,
    },
    outputs = {
        bins = {
            bobrwm = "Bobrwm.app/Contents/MacOS/bobrwm-cli",
        },
        apps = {
            ["Bobrwm.app"] = "Bobrwm.app",
        },
        checks = {
            { "bobrwm", "--version" },
            { "bobrwm", "--help" },
        },
    },
    platforms = {
        ["aarch64-macos"] = {
            default_version = "0.1.0-main+3aa7177176ae",
        },
    },
    versions = {
        ["0.1.0-main+14960e9e58a0"] = {
            digests = {
                ["aarch64-macos"] = "262571cfd078600acb6a1dc2c87de44019c579a0ce7b7b49ff29ed8d26e2a935",
            },
            trees = {
                ["aarch64-macos"] = "1e2ea25eb68eece41540de759e6a3adf648f4075f5ec46088c14f1a298e98bd8",
            },
            commit = "14960e9e58a023598896c3dc1dd4eaba50a27650",
            serial = 20261122131500,
        },
        ["0.1.0-main+3aa7177176ae"] = {
            digests = {
                ["aarch64-macos"] = "31337d51859dc05d5ded66b55ae7977b3fd81380826cfdbc91dad929e2120ad8",
            },
            trees = {
                ["aarch64-macos"] = "43ce13b3e4e6000b7219217d0589a03bae18344e9ec6aba7d2a45f75b4f4a9fe",
            },
            commit = "3aa7177176ae0085ad4591184148c928d44c4be9",
            serial = 20261209143556,
        },
    },
}
