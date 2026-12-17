return {
    name = "pandoc",
    description = "Convert documents between markup formats",
    homepage = "https://pandoc.org",
    recipe_maintainers = { "tale" },
    default_license = "GPL-2.0-or-later",
    upstream = {
        github = "jgm/pandoc",
        repository_id = 571770,
        tag = "{version}",
    },
    prebuilt = {
        github = "jgm/pandoc",
        tag = "{version}",
        asset = "pandoc-{version}-{target}",
    },
    outputs = {
        bins = { "pandoc" },
        checks = {
            { "pandoc", "--version" },
            {
                "sh",
                "-c",
                [[set -e
printf '# Title\n\nhello *world*\n' | pandoc -f markdown -t html | grep -q '<em>world</em>'
printf '%s\n' ok]],
            },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            target = "linux-arm64.tar.gz",
            default_version = "3.15",
        },
        ["aarch64-macos"] = {
            target = "arm64-macOS.zip",
            default_version = "3.15",
            prebuilt = {
                github = "jgm/pandoc",
                tag = "{version}",
                asset = "pandoc-{version}-{target}",
            },
        },
        ["x86_64-linux"] = {
            target = "linux-amd64.tar.gz",
            default_version = "3.15",
        },
    },
    versions = {
        ["3.14"] = {
            digests = {
                ["aarch64-linux"] = "c692f3d78a415741bbbac4cdbbbe26fa7edca1f43d2301b982fbf4009cc8cf7f",
                ["aarch64-macos"] = "58d6593884fec9d4424b641b92503c316d9c36decb2891ff8d73ae74dd3b6304",
                ["x86_64-linux"] = "c5f4720cdefb3f7bdc5d07202ef579feef0d1370773c873804dd8fdaa8c4f1b8",
            },
            trees = {
                ["aarch64-linux"] = "c27acfea3ab8579b24ddae2c5c40fb7ba610f05e88603bb19b4765e9f4845551",
                ["aarch64-macos"] = "892e4bb71cd58bc86457f68a9462e6974fb0f2653858d48c66c47c4b3f5fe733",
                ["x86_64-linux"] = "caea124dc2f44f0501d2789028a2f5803b987999eab93e60057ee16b37f2fc4d",
            },
        },
        ["3.15"] = {
            digests = {
                ["aarch64-linux"] = "715e5137b7594c243c4f5462ebae6d62d9d3f5bfa826f4ae833ade5e40a07052",
                ["aarch64-macos"] = "71b87dae3a842e217588afcc2a263562eed7e97c262b15793721d7a687f17903",
                ["x86_64-linux"] = "b1b952cf00581713d9141f571b1855bc40fc766061ea97e51bba6f48efa0ddac",
            },
            trees = {
                ["aarch64-linux"] = "46a8950601fec64f5edd66adb2336f799104455adb1391d5f2333d9632acc8af",
                ["aarch64-macos"] = "2d11e7fc0d44ec70fd45cde0664f8df192136caaa4623b7aadf32200a4f889c1",
                ["x86_64-linux"] = "f65b0934bccb926ecc47a277dcd75d2efb51dbd0849783cf7e725956b3b338a1",
            },
        },
    },
}
