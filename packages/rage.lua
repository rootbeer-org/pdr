return {
    name = "rage",
    description = "Encrypt files using the age format",
    homepage = "https://github.com/str4d/rage",
    recipe_maintainers = { "tale" },
    default_license = "Apache-2.0",
    upstream = {
        github = "str4d/rage",
        repository_id = 213749542,
        tag = "v{version}",
    },
    prebuilt = {
        github = "str4d/rage",
        tag = "v{version}",
        asset = "rage-{tag}-{target}.tar.gz",
        steps = {
            install = {
                { "rm", "-f", "rage/rage-mount" },
            },
        },
    },
    outputs = {
        bins = { "rage", "rage-keygen" },
        checks = {
            { "rage", "--version" },
            { "rage-keygen", "--version" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            target = "arm64-linux",
            default_version = "0.13.0",
        },
        ["aarch64-macos"] = {
            target = "arm64-darwin",
            default_version = "0.13.0",
        },
        ["x86_64-linux"] = {
            target = "x86_64-linux",
            default_version = "0.13.0",
        },
    },
    versions = {
        ["0.12.1"] = {
            digests = {
                ["aarch64-linux"] = "d6814986f9fb0c62bdd4f40a3672468ef3d64d0a3e894ffceb6d1a618309964b",
                ["aarch64-macos"] = "25478bfca7085c7bf59e9f552907d4d0f4635e8de501b0b3553949edef39053e",
                ["x86_64-linux"] = "c5d7ab41fbf1213590e89721fd2b8eb122e84518c155ce35866f1c5759a3a29f",
            },
            revision = 2,
        },
        ["0.13.0"] = {
            digests = {
                ["aarch64-linux"] = "f48eac81b9cfd73955e5290626ced1880a7a1191151e67e63520b5a59b19f614",
                ["aarch64-macos"] = "d2a49d2b30ad8827a0e6f0d8f6932d7bc9126462fdfb214ad7a73758be524a7a",
                ["x86_64-linux"] = "b1b17f1be957953f92540527cbf1deca282a58cba780221d5762483580d4a7af",
            },
            trees = {
                ["aarch64-linux"] = "950d3e61558573bfd98c722c06ad8b49faf6e7e88b947b265579950dee737ec3",
                ["aarch64-macos"] = "36ee5063a4a521bb39ef1050d85a42418e7880241e82cb0ec2e59bf92d89a4d9",
                ["x86_64-linux"] = "a3a8991827dcc4970d142a2caa4552b3679ef30229ff184f25470b3b95c48981",
            },
        },
    },
}
