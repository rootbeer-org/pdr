return {
    name = "rustic",
    description = "Back up files with deduplication and encryption",
    homepage = "https://rustic.cli.rs",
    recipe_maintainers = { "tale" },
    default_license = "Apache-2.0",
    upstream = {
        github = "rustic-rs/rustic",
        repository_id = 469809167,
        tag = "v{version}",
    },
    prebuilt = {
        github = "rustic-rs/rustic",
        tag = "v{version}",
        asset = "rustic-{tag}-{target}.tar.gz",
    },
    outputs = {
        bins = { "rustic" },
        checks = {
            { "rustic", "--version" },
            { "rustic", "backup", "--help" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            target = "aarch64-unknown-linux-musl",
            default_version = "0.12.1",
        },
        ["aarch64-macos"] = {
            target = "aarch64-apple-darwin",
            default_version = "0.12.1",
        },
        ["x86_64-linux"] = {
            target = "x86_64-unknown-linux-musl",
            default_version = "0.12.1",
        },
    },
    versions = {
        ["0.12.0"] = {
            digests = {
                ["aarch64-linux"] = "192d0701216edecba4d523b5ce0e1183b3904140791789ee4974bf70b41b483b",
                ["aarch64-macos"] = "a8f7ddf306bdad9dca7670fba9a009509300190f84fe7fb8efde5997ccd37348",
                ["x86_64-linux"] = "c7dc0772bb6e81f9acdcd7c2642c076c99455b20e3a57b2dfc1b7caee0035184",
            },
        },
        ["0.12.1"] = {
            digests = {
                ["aarch64-linux"] = "4bf9b5286ca9c43b8659e29fac864f63890ef04326b0e0ae4b0674e4fa466784",
                ["aarch64-macos"] = "62e2fd58c0b0d48e059169c8a2f38b7c94edbdd5bca608ce655b55ff697f619d",
                ["x86_64-linux"] = "b1b9adaa4f41b4ebf52d4e1309e1715495bf5759afe6740d203dadbd400ee346",
            },
            trees = {
                ["aarch64-linux"] = "e44292602a21d0b8862ec52445562a103cb1c412698e5fdf6f3e1a13081f0fb9",
                ["aarch64-macos"] = "93db81ead94a5a49af65f546a18309da8556d253335dc427b00ec98365d4cf07",
                ["x86_64-linux"] = "fa58a67ff1df2e7307757d5afd913001669e7563ee48f15f38e4ddacf9eb5f53",
            },
        },
    },
}
