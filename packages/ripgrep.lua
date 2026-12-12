return {
    name = "ripgrep",
    aliases = { "rg" },
    description = "Search file contents with regular expressions",
    homepage = "https://github.com/BurntSushi/ripgrep",
    recipe_maintainers = { "tale" },
    default_license = "Unlicense",
    upstream = {
        github = "BurntSushi/ripgrep",
        repository_id = 53631945,
        tag = "{version}",
    },
    prebuilt = {
        github = "BurntSushi/ripgrep",
        tag = "{version}",
        asset = "ripgrep-{tag}-{target}.tar.gz",
    },
    outputs = {
        bins = { "rg" },
        checks = {
            { "rg", "--version" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            target = "aarch64-unknown-linux-musl",
            default_version = "16.0.0",
        },
        ["aarch64-macos"] = {
            target = "aarch64-apple-darwin",
            default_version = "16.0.0",
        },
        ["x86_64-linux"] = {
            target = "x86_64-unknown-linux-musl",
            default_version = "16.0.0",
        },
    },
    versions = {
        ["15.2.0"] = {
            digests = {
                ["aarch64-linux"] = "800b1e7206afe799dfb5a6901f23147cfaabe0e52210538100f61e86e1740915",
                ["aarch64-macos"] = "3750b2e93f37e0c692657da574d7019a101c0084da05a790c83fd335bad973e4",
                ["x86_64-linux"] = "33e15bcf1624b25cdd2a55813a47a2f95dbe126268203e76aa6a585d1e7b149c",
            },
            revision = 3,
        },
        ["16.0.0"] = {
            digests = {
                ["aarch64-linux"] = "374f1886be881e8e8683d7107278f7af1b6017fda75eb97de71f5783f42b0110",
                ["aarch64-macos"] = "5a145656d5067144001bfce6648767fd3254599aa736f1ffdb7fb907760b8ca1",
                ["x86_64-linux"] = "54268ab4643c00a290a29b0086066d64b3f56236dd805ec64629a86f9bd29fd0",
            },
            trees = {
                ["aarch64-linux"] = "aaa8936ea1c060a1fad1afd756e2b4fa55e4c957c2eb506dddf0865cce5709ba",
                ["aarch64-macos"] = "8a02b382a53443f8738b13f08ed8c9bd2ac15af4580dbd8fa99d966ca6fcd18a",
                ["x86_64-linux"] = "29941875b762d40dbaf91c2d3527b911dc030d4d6c62eae95bff9a865e3e8076",
            },
        },
    },
}
