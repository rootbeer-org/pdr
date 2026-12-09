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
            default_version = "1.14.8",
        },
        ["aarch64-macos"] = {
            target = "darwin-arm64",
            default_version = "1.14.8",
        },
        ["x86_64-linux"] = {
            target = "linux-amd64",
            default_version = "1.14.8",
        },
    },
    versions = {
        ["1.14.7"] = {
            digests = {
                ["aarch64-linux"] = "b5537c9e59ab60c763bee9ab476bf936ecd400799ff670e1f1e8e19182f8233a",
                ["aarch64-macos"] = "7eb6696ead7f6b1a2451fc50f022f4634cdaf7298af963e13c290c5583e185b9",
                ["x86_64-linux"] = "823deb86e20d79f08d000b266e63e4bffc772ee80364ce405bad5659bcacfb18",
            },
        },
        ["1.14.8"] = {
            digests = {
                ["aarch64-linux"] = "8ccbb38dce92262f72f1f520b19c64c1f74cae9f21e3419f86aaf170cb0083b0",
                ["aarch64-macos"] = "36d7d40bed75ce03e9a8e78b782b7d56b75d819fe2fe27447388149e4ab83c84",
                ["x86_64-linux"] = "cb13f4841d9c41763bf5e95a8a069bfac5d5e914bb99d4d0f3d53ce3b63a7ece",
            },
        },
    },
}
