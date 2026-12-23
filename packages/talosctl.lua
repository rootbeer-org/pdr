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
            default_version = "1.15.0",
        },
        ["aarch64-macos"] = {
            target = "darwin-arm64",
            default_version = "1.15.0",
        },
        ["x86_64-linux"] = {
            target = "linux-amd64",
            default_version = "1.15.0",
        },
    },
    versions = {
        ["1.14.9"] = {
            digests = {
                ["aarch64-linux"] = "e75450661b8c3a814272feebb73c206abe6c35a6a14e7ae2411ba0acef835129",
                ["aarch64-macos"] = "2a2452656e27e021e347b5b71c36710c59ec660c0d9cd342125d0b89df9b83ea",
                ["x86_64-linux"] = "08a909d44f01b9e808734cef4d06c8968b98c4518af2a26f98bcbd21c7e112f8",
            },
        },
        ["1.15.0"] = {
            digests = {
                ["aarch64-linux"] = "039f7b831dabb96a7811d9e7330a974e9cbf16d6e6f81406a54b1a47ec146399",
                ["aarch64-macos"] = "09128abdc02211ad46ff4061fddb35e677f899b01cb4d27eb88029a0a9fe88e6",
                ["x86_64-linux"] = "609de34d0484df86edd70c75b6718e5de7260f11ca7b55cd68bc629d8fccd8da",
            },
        },
    },
}
