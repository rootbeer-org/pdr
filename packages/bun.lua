return {
    name = "bun",
    description = "JavaScript runtime, bundler, test runner, and package manager",
    homepage = "https://bun.sh",
    recipe_maintainers = { "tale" },
    default_license = "MIT",
    upstream = {
        github = "oven-sh/bun",
        repository_id = 357728969,
        tag = "bun-v{version}",
    },
    prebuilt = {
        github = "oven-sh/bun",
        tag = "bun-v{version}",
        asset = "bun-{target}.zip",
        install = {
            Archive = {
                format = "Zip",
                strip_prefix = "bun-{target}",
            },
        },
        steps = {
            install = {
                { "ln", "-s", "bun", "bunx" },
            },
        },
    },
    outputs = {
        bins = {
            bun = "bun",
            bunx = "bunx",
        },
        checks = {
            { "bun", "--version" },
            { "bun", "-e", "console.log(1+1)" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            target = "linux-aarch64",
            default_version = "1.5.0",
        },
        ["aarch64-macos"] = {
            target = "darwin-aarch64",
            default_version = "1.5.0",
        },
        ["x86_64-linux"] = {
            target = "linux-x64",
            default_version = "1.5.0",
        },
    },
    versions = {
        ["1.4.5"] = {
            digests = {
                ["aarch64-linux"] = "18656a3bf0ea5641f5796ae4213b75255579a70a0fded2f337933785568cdf84",
                ["aarch64-macos"] = "b5d6bc2e13caf14e57c89661e89efd073ff16165b41bfe43882616410609cd10",
                ["x86_64-linux"] = "94559b3b528995a49452f9f2404cec74f2efd7d06e0a000a8cd214b02c3666eb",
            },
            trees = {
                ["aarch64-linux"] = "65ee8257b8604a9f5decfd404a2e76aca43603f60aea675841adf321aa09691d",
                ["aarch64-macos"] = "e2034be4c320939991c0136dd67ac549825fea5ebacdbec4359982d63a0731b1",
                ["x86_64-linux"] = "d0ed15892e7593ca1e428f782ba9c21d047ae1780d544f3e509e56bfb29be0f5",
            },
        },
        ["1.5.0"] = {
            digests = {
                ["aarch64-linux"] = "24f0230bcb70747cf48920197a22ba4e057d67636381a3a764b6a77f7062f159",
                ["aarch64-macos"] = "f194c2c97c18cf3b1e55b5be86bcc6f31d8fb614e196da266986df44027e6e67",
                ["x86_64-linux"] = "a88270d43012c3dd0bf41f1977af753851c383b179c889ae1dba822c43533b8e",
            },
            trees = {
                ["aarch64-linux"] = "5d493375040725cad01ac35176517cd7db3de57e4bb3c7824a38b7d2c955999e",
                ["aarch64-macos"] = "5c0f3a96b76b98b5e7aae1a6b15d7d0368a8ef42ccf16031c54d4f03a9d678ca",
                ["x86_64-linux"] = "ab4f278c11bc28a16982838a3aae0a54b0a94d6604a3efaf5e673c0105d1f1df",
            },
        },
    },
}
