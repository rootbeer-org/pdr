return {
    name = "zmx",
    description = "Persist terminal sessions",
    homepage = "https://zmx.sh",
    recipe_maintainers = { "tale" },
    default_license = "MIT",
    upstream = {
        github = "neurosnap/zmx",
        repository_id = 1073900202,
        tag = "v{version}",
    },
    prebuilt = {
        github = "neurosnap/zmx",
        tag = "v{version}",
        asset = "zmx-{version}-{target}.tar.gz",
    },
    outputs = {
        bins = { "zmx" },
        checks = {
            { "zmx", "version" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            target = "linux-aarch64",
            default_version = "1.0.2",
        },
        ["aarch64-macos"] = {
            target = "macos-aarch64",
            default_version = "1.0.2",
        },
        ["x86_64-linux"] = {
            target = "linux-x86_64",
            default_version = "1.0.2",
        },
    },
    versions = {
        ["1.0.1"] = {
            digests = {
                ["aarch64-linux"] = "868de83abc66dc59a5c864ecdef4d5cb763985eedf8b9c1099af9ce75e51fc6b",
                ["aarch64-macos"] = "eb062a16f6d2570958622523e9f8965d9dbb238fd417ad7be33d69025ddb661a",
                ["x86_64-linux"] = "47319ff9f330b65e14dc799517699d13c5f322820d08abecab99f8b18beaaa2d",
            },
        },
        ["1.0.2"] = {
            digests = {
                ["aarch64-linux"] = "630c47a1ff93112df5a323e4cee8bfe9abaec0d16501f7f160c33093b914ee7c",
                ["aarch64-macos"] = "340732b4c4251162487e7865af05b29c45b5ebb667647452916f37253c5e6565",
                ["x86_64-linux"] = "2b749b04da1f09a60d08b296b0cb530408f45673bd1e26d6c004b7d96d36f4dd",
            },
            trees = {
                ["aarch64-linux"] = "7b1b681bd0750048eedd4e1d47ce7ecff28526382231604349b20501e45c1aee",
                ["aarch64-macos"] = "b39dcfafeb88627b6d16940f66ee865f283d373e4a3e7efb6802d22bffb64b8e",
                ["x86_64-linux"] = "15d5d8ec7d1d2ae4ef3be381d8fa18400e03a9826526e1e675d1adde493d420a",
            },
        },
    },
}
