return {
    name = "starship",
    description = "Customizable prompt for any shell",
    homepage = "https://starship.rs",
    recipe_maintainers = { "tale" },
    default_license = "ISC",
    upstream = {
        github = "starship/starship",
        repository_id = 178991158,
        tag = "v{version}",
    },
    prebuilt = {
        github = "starship/starship",
        tag = "v{version}",
        asset = "starship-{target}.tar.gz",
    },
    outputs = {
        bins = { "starship" },
        checks = {
            { "starship", "--version" },
            { "starship", "init", "zsh" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            target = "aarch64-unknown-linux-musl",
            default_version = "1.28.2",
        },
        ["aarch64-macos"] = {
            target = "aarch64-apple-darwin",
            default_version = "1.28.2",
        },
        ["x86_64-linux"] = {
            target = "x86_64-unknown-linux-musl",
            default_version = "1.28.2",
        },
    },
    versions = {
        ["1.28.1"] = {
            digests = {
                ["aarch64-linux"] = "d75976c3c9dc52da148657e7615ac04f7aa93ae0c87e5c67cd938e252812bdb4",
                ["aarch64-macos"] = "96fa6d873e164a4a426bdf4189858c6b8ccf7d29375ca2f5b2e6f8082509c8e5",
                ["x86_64-linux"] = "e37c84a07c3ed34da273934c2474380ddac1f1c67a6593051e8a938b04e3e168",
            },
            trees = {
                ["aarch64-linux"] = "bd637b6095d9188b3acaadc70351a7f288e14aa729a85e8feb2058d8c9ca37af",
                ["aarch64-macos"] = "5a2e61df0c59b48c2adb8c4ddc5abc2fed9c3d92eee0c5bd3befaf22e33129e9",
                ["x86_64-linux"] = "c15495e6f08564a168079c09dbfd5184cc93df29fea05a4b3edfc0ec376a4c70",
            },
        },
        ["1.28.2"] = {
            digests = {
                ["aarch64-linux"] = "eae0760af02b201faf07e08c08af1685b7ec6f95442fba320963d467d4454440",
                ["aarch64-macos"] = "418f2034a2e2ffd9d0c32f43ac22ea30f7259ca3b45e50fa6f56f7eacea4fb2a",
                ["x86_64-linux"] = "16fd950df14f210db93dfe31c81ba8acaa4efb0db5cb5162d8cee99fbb36cc98",
            },
            trees = {
                ["aarch64-linux"] = "90254685a6a51d2084357339d23e7b6cafc8418c5e74b952e8d2f358757c05fa",
                ["aarch64-macos"] = "ec6f80a9c228950c6a763ac202e706f69996d5be01cc35368fabd81752f23e6d",
                ["x86_64-linux"] = "7edfebe11fe9dce5c69ac4d131a0fabd5b079ddbbd33e895eb28b9d04a0c9ac7",
            },
        },
    },
}
