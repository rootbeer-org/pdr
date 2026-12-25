return {
    name = "pnpm",
    description = "Node.js package manager with a shared content-addressed store",
    homepage = "https://pnpm.io",
    recipe_maintainers = { "tale" },
    default_license = "MIT",
    upstream = {
        github = "pnpm/pnpm",
        repository_id = 50565430,
        tag = "v{version}",
    },
    prebuilt = {
        github = "pnpm/pnpm",
        tag = "v{version}",
        asset = "pnpm-{target}.tar.gz",
    },
    outputs = {
        bins = { "pnpm" },
        checks = {
            { "pnpm", "--version" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            target = "linux-arm64",
            default_version = "12.31.0",
        },
        ["aarch64-macos"] = {
            target = "darwin-arm64",
            default_version = "12.31.0",
        },
        ["x86_64-linux"] = {
            target = "linux-x64",
            default_version = "12.31.0",
        },
    },
    versions = {
        ["12.30.1"] = {
            digests = {
                ["aarch64-linux"] = "678a1e17b3c7e2c47222b6b0c64e461bac9aa5a392c093fe86842591a9c48322",
                ["aarch64-macos"] = "b122680cd2a0c6278567d03318348d4bc7236f59d51b4e875ee433386a6df747",
                ["x86_64-linux"] = "49bb526fbc273538be733746d044ac016f20b12c74bf57dd35f5296c433ca2c2",
            },
            trees = {
                ["aarch64-linux"] = "37943a9c961e92a86d8590e0713de6842f02261bb774c3bf5df053e36f57da2b",
                ["aarch64-macos"] = "a189d70790a5fcfb7f262f6ac30050d89448dfed687e18d5977a664322664f89",
                ["x86_64-linux"] = "a6b95fc3fb165af15bcddd01417d6a79d6b55aaf2be63410a6e09844426efa13",
            },
        },
        ["12.31.0"] = {
            digests = {
                ["aarch64-linux"] = "5bc2b54b4840527a9490445953c73c15613042f90a17a046aa80d01ea7677327",
                ["aarch64-macos"] = "c8163d4856716a7bd40c0048901d6203e139da62bc113339182fdfdeed9270f9",
                ["x86_64-linux"] = "d944b01e5fd762fef32b70e8ffcfbf52ff59d3c4d68f3c0b0122a4d24ca07c6a",
            },
            trees = {
                ["aarch64-linux"] = "e4300b06d362ca270f2d83c1601b2e6d859a68e018e828f11502da393eb36c51",
                ["aarch64-macos"] = "e73be732accca0d4cc5542905702ab5b39903e2b78a8a7aecbc0ca9ad1ef96f9",
                ["x86_64-linux"] = "41d4df897b53c95d26d41eba50f5f7f918868842f9fa5d7c1810cd47406bee5c",
            },
        },
    },
}
