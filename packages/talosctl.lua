return {
    name = "talosctl",
    description = "Manage Talos Linux clusters",
    homepage = "https://www.siderolabs.com/talos-linux",
    recipe_maintainers = { "tale" },
    default_license = "MPL-2.0",
    upstream = {
        github = "siderolabs/talos",
        repository_id = 109451092,
        tag = "v{version}",
    },
    prebuilt = {
        github = "siderolabs/talos",
        tag = "v{version}",
        asset = "talosctl-{target}",
    },
    outputs = {
        bins = { "talosctl" },
        checks = {
            { "talosctl", "version", "--client" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            target = "linux-arm64",
            default_version = "1.14.9",
        },
        ["aarch64-macos"] = {
            target = "darwin-arm64",
            default_version = "1.14.9",
        },
        ["x86_64-linux"] = {
            target = "linux-amd64",
            default_version = "1.14.9",
        },
    },
    versions = {
        ["1.14.8"] = {
            digests = {
                ["aarch64-linux"] = "8ccbb38dce92262f72f1f520b19c64c1f74cae9f21e3419f86aaf170cb0083b0",
                ["aarch64-macos"] = "36d7d40bed75ce03e9a8e78b782b7d56b75d819fe2fe27447388149e4ab83c84",
                ["x86_64-linux"] = "cb13f4841d9c41763bf5e95a8a069bfac5d5e914bb99d4d0f3d53ce3b63a7ece",
            },
        },
        ["1.14.9"] = {
            digests = {
                ["aarch64-linux"] = "e75450661b8c3a814272feebb73c206abe6c35a6a14e7ae2411ba0acef835129",
                ["aarch64-macos"] = "2a2452656e27e021e347b5b71c36710c59ec660c0d9cd342125d0b89df9b83ea",
                ["x86_64-linux"] = "08a909d44f01b9e808734cef4d06c8968b98c4518af2a26f98bcbd21c7e112f8",
            },
        },
    },
}
