return {
    name = "neovim",
    aliases = { "nvim" },
    description = "Vim-based text editor",
    homepage = "https://neovim.io",
    recipe_maintainers = { "tale" },
    default_license = "Apache-2.0 AND Vim",
    upstream = {
        github = "neovim/neovim",
        repository_id = 16408992,
        tag = "v{version}",
    },
    prebuilt = {
        github = "neovim/neovim",
        tag = "v{version}",
        asset = "nvim-{target}.tar.gz",
    },
    outputs = {
        bins = { "nvim" },
        checks = {
            { "nvim", "--version" },
            {
                "nvim",
                "--headless",
                "-u",
                "NONE",
                "-i",
                "NONE",
                "-n",
                "-c",
                "lua assert(vim.fn.filereadable(vim.env.VIMRUNTIME .. '/syntax/syntax.vim') == 1)",
                "-c",
                "qa!",
            },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            target = "linux-arm64",
            default_version = "0.13.0",
        },
        ["aarch64-macos"] = {
            target = "macos-arm64",
            default_version = "0.13.0",
        },
        ["x86_64-linux"] = {
            target = "linux-x86_64",
            default_version = "0.13.0",
        },
    },
    versions = {
        ["0.12.6"] = {
            digests = {
                ["aarch64-linux"] = "8f1f64a0bdb97247034038c3823c6cbad5bdf9ecd5751b85494b71c3ee04c815",
                ["aarch64-macos"] = "1dbd148222b051ba6c307c4d17a318ed083df018a4f6a5a0ce46955ffc9ab87b",
                ["x86_64-linux"] = "474430d53e6264f6d6dd18db42d6dc9df3a1b56ca9e88a325bbf860e1a811d87",
            },
        },
        ["0.13.0"] = {
            digests = {
                ["aarch64-linux"] = "2b7008f7f7dbf794b5d9e9a21422d629b4e46df98954b67eca1e0700c21f98b8",
                ["aarch64-macos"] = "e7370c530d093f0e3091fb49a0251f541bfa2dcadc09f39acc78521e0f011c47",
                ["x86_64-linux"] = "c5729f72f4e1928b5a986237f6b9e0751471724734389c3d6110dab857a805a0",
            },
            trees = {
                ["aarch64-linux"] = "b2ed2d5040d8f50d23d8047a728818713f775c6b6c3eb5bca6754a7d2c888f70",
                ["aarch64-macos"] = "f9b8573f035c27ddce1434f8d86abf896fe58d67cb1f830fc4cec231e6d98047",
                ["x86_64-linux"] = "91f3721804842b33f6af7d74a9d52dbb3f87ae0499b5d4650aa745dd52075db5",
            },
        },
    },
}
