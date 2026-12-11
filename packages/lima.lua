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
            default_version = "2.3.1",
        },
        ["aarch64-macos"] = {
            target = "Darwin-arm64",
            default_version = "2.3.1",
        },
        ["x86_64-linux"] = {
            target = "Linux-x86_64",
            default_version = "2.3.1",
        },
    },
    versions = {
        ["2.3.0"] = {
            digests = {
                ["aarch64-linux"] = "7e295d243d9b9439fa05628500daff4371a6861cc7e995ac4af4a0781f736cc6",
                ["aarch64-macos"] = "b7af444bd8f91d3c307477e562f2cf3bd7595d62b9429185e4fa841563578cfc",
                ["x86_64-linux"] = "cc8ba97f1c801b899f7c9eda9919dfc4ce4fa2c140c53e5add15aa2d0a1936f9",
            },
        },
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
    },
}
