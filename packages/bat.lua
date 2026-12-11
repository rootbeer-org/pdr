return {
    name = "bat",
    description = "View files with syntax highlighting",
    homepage = "https://github.com/sharkdp/bat",
    recipe_maintainers = { "tale" },
    default_license = "Apache-2.0",
    upstream = {
        github = "sharkdp/bat",
        repository_id = 130464961,
        tag = "v{version}",
    },
    prebuilt = {
        github = "sharkdp/bat",
        tag = "v{version}",
        asset = "bat-{tag}-{target}.tar.gz",
    },
    outputs = {
        bins = { "bat" },
        checks = {
            { "bat", "--version" },
            { "bat", "--list-languages" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            target = "aarch64-unknown-linux-musl",
            default_version = "0.27.0",
        },
        ["aarch64-macos"] = {
            target = "aarch64-apple-darwin",
            default_version = "0.27.0",
        },
        ["x86_64-linux"] = {
            target = "x86_64-unknown-linux-musl",
            default_version = "0.27.0",
        },
    },
    versions = {
        ["0.26.1"] = {
            digests = {
                ["aarch64-linux"] = "6369242c584065f195fb20cb36fbd7cb63ae690605bbe89868a7596b596c2c23",
                ["aarch64-macos"] = "e30beff26779c9bf60bb541e1d79046250cb74378f2757f8eb250afddb19e114",
                ["x86_64-linux"] = "0dcd8ac79732c0d5b136f11f4ee00e581440e16a44eab5b3105b611bbf2cf191",
            },
            revision = 2,
        },
        ["0.27.0"] = {
            digests = {
                ["aarch64-linux"] = "4a071fc6bcf3cd6eca70981b172cf0f0e25ba8caa286daddaf4303576172f9bd",
                ["aarch64-macos"] = "3bd50d70e1a2c52c57b4ffaaee3113595ec970604bf1b4e2e0992e3e1752c23b",
                ["x86_64-linux"] = "350b244087c555d316f82c3c2ee45e3273b4dac2530890be892452eb8aa3d22c",
            },
            trees = {
                ["aarch64-linux"] = "34e250eb715db0d40d78a3d8f8744ad782912cb075dc90785d0ad255a98550b4",
                ["aarch64-macos"] = "5656ef5e3208a0ae9e2e9bb59e554bbc4868110b6d2777a42248931921656aad",
                ["x86_64-linux"] = "0f6fbe7b12ff3becdf56c973d28d18bcc75f66822b69131ac4f1c061d4e4c471",
            },
        },
    },
}
