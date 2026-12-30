return {
    name = "delta",
    aliases = { "git-delta" },
    description = "View git and diff output with syntax highlighting",
    homepage = "https://dandavison.github.io/delta/",
    recipe_maintainers = { "tale" },
    default_license = "MIT",
    upstream = {
        github = "dandavison/delta",
        repository_id = 193526915,
        tag = "{version}",
    },
    prebuilt = {
        github = "dandavison/delta",
        tag = "{version}",
        asset = "delta-{tag}-{target}.tar.gz",
    },
    outputs = {
        bins = { "delta" },
        checks = {
            { "delta", "--version" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            target = "aarch64-unknown-linux-gnu",
            default_version = "0.26.3",
        },
        ["aarch64-macos"] = {
            target = "aarch64-apple-darwin",
            default_version = "0.26.3",
        },
        ["x86_64-linux"] = {
            target = "x86_64-unknown-linux-musl",
            default_version = "0.26.3",
        },
    },
    versions = {
        ["0.25.0"] = {
            digests = {
                ["aarch64-linux"] = "116f1fc17f8eb68a41c2fb80222b6a5ff6c864403b224b7da71eb98264df6db8",
                ["aarch64-macos"] = "a18a04a2f09b20851e56b51c7ef85aafe47a241fdd223b9e1936f3ba3f17d35d",
                ["x86_64-linux"] = "40a419159a6edcc8f8e23cdb68c7cbc6bb3648410e3d0261f680894ce57e9960",
            },
            trees = {
                ["aarch64-linux"] = "ea0e7dce5c4baacd027ed5e3171d212935d3615bffb0b6e17d3ed4b189bcc066",
                ["aarch64-macos"] = "c7def88661a32b6ee562804f7518ee133a0eb703be895e17f7d2bb9169a3bf0f",
                ["x86_64-linux"] = "fc49b03623d4f12399173705a72a4639de5be45af7c8030410daa2a909a6a95a",
            },
        },
        ["0.26.3"] = {
            digests = {
                ["aarch64-linux"] = "55cb094e98d559d1449475dd9309d92e5f24abc1762dcf6e7cc8ea718ec96da1",
                ["aarch64-macos"] = "1b054def8f4fd734720751810576e6f283e8160d352ba12a620ced87c608eecd",
                ["x86_64-linux"] = "b9fb6e6d85b4fa2524b96d9aca47ae3c012de6a0257031a3c64ef368d5380ace",
            },
            trees = {
                ["aarch64-linux"] = "82f63c6d3bf9dd4a1b927c3662bdd02f87663eb15be3ecbb983e259a39a4c5b9",
                ["aarch64-macos"] = "0caeeb6f7679d18e795bb90edb99209f0460ee62d8d0320a1f71122f184e5470",
                ["x86_64-linux"] = "3f50ebe6c644d58c2b7f33cf5a431fa51c4c062eeb7e3e7832421604645474e2",
            },
        },
    },
}
