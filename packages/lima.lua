return {
    name = "lima",
    description = "Run Linux virtual machines with file sharing and port forwarding",
    homepage = "https://lima-vm.io/",
    recipe_maintainers = { "tale" },
    default_license = "Apache-2.0",
    upstream = {
        github = "lima-vm/lima",
        repository_id = 367284699,
        tag = "v{version}",
    },
    prebuilt = {
        github = "lima-vm/lima",
        tag = "v{version}",
        asset = "lima-{version}-{target}.tar.gz",
    },
    outputs = {
        bins = { "lima", "limactl" },
        checks = {
            { "limactl", "--version" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            target = "Linux-aarch64",
            default_version = "2.3.2",
        },
        ["aarch64-macos"] = {
            target = "Darwin-arm64",
            default_version = "2.3.2",
        },
        ["x86_64-linux"] = {
            target = "Linux-x86_64",
            default_version = "2.3.2",
        },
    },
    versions = {
        ["2.3.1"] = {
            digests = {
                ["aarch64-linux"] = "95860913c46c8e6be92c56fa12e878fd81d37f072edae4456bde10433146e1fc",
                ["aarch64-macos"] = "79d2b6c357cfd1c4a93ead440d7f545c5b5e159d1c2090c4a2b418cfa4198bc1",
                ["x86_64-linux"] = "7689effbf7725295236084c620d8f6c53e3a5a8d262f14c92fd2e19459e51f13",
            },
            trees = {
                ["aarch64-linux"] = "c282b6c6902c61c1f01ab59b07ac6cb96e62be1d57815e8336be3fb2230a34a2",
                ["aarch64-macos"] = "1a4a96c04f4a735d5dbfea819bb7292fb6f5d990fe0f8661a419f0db24eb72eb",
                ["x86_64-linux"] = "17db0f4b9bf0f3f26732a44a7c99ddafc884e98936c3c03b7ea43c040c963314",
            },
        },
        ["2.3.2"] = {
            digests = {
                ["aarch64-linux"] = "18cd5294b3433342c7063e953c3480f1cfbad1d623da190e4a6efacf8e8acac0",
                ["aarch64-macos"] = "40fcf4757d218735382c25ac69b82eb6cff87e85f55eb476352372080d92cf51",
                ["x86_64-linux"] = "3abeb717581deae347d8ef0ae3e27483ece12b21416000774f6865008dafe399",
            },
            trees = {
                ["aarch64-linux"] = "371a77d7f2075c0b4e45c820950f431ed3bf81dc3b362cdf3d05f57720585be0",
                ["aarch64-macos"] = "b86f586ea1f50058835942a89c61aa8e0f8576745cbe7b71d003bf2bf86292d8",
                ["x86_64-linux"] = "0047317b6f9814cf807ca2ab98a9fc08092b5100dad713851e943e2840408cde",
            },
        },
    },
}
