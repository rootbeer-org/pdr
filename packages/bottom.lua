return {
    name = "bottom",
    aliases = { "btm" },
    description = "Monitor processes and system resources",
    homepage = "https://bottom.pages.dev/",
    recipe_maintainers = { "tale" },
    default_license = "MIT",
    upstream = {
        github = "ClementTsang/bottom",
        repository_id = 205042455,
        tag = "{version}",
    },
    prebuilt = {
        github = "ClementTsang/bottom",
        tag = "{version}",
        asset = "bottom_{target}.tar.gz",
    },
    outputs = {
        bins = { "btm" },
        checks = {
            { "btm", "--version" },
            { "btm", "--help" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            target = "aarch64-unknown-linux-musl",
            default_version = "0.16.1",
        },
        ["aarch64-macos"] = {
            target = "aarch64-apple-darwin",
            default_version = "0.16.1",
        },
        ["x86_64-linux"] = {
            target = "x86_64-unknown-linux-musl",
            default_version = "0.16.1",
        },
    },
    versions = {
        ["0.16.0"] = {
            digests = {
                ["aarch64-linux"] = "288f5fe1c8589d5b7ff4d608e9baef23d85b4d18051985c0f82db9a50b544613",
                ["aarch64-macos"] = "fcfe9c14dcc9d0e84958e1dd3c0521f03dbbb1057475458bc800a2d00805de0e",
                ["x86_64-linux"] = "5d4b33f6fc0f21746d8a83f199079874a877b7e00739d5426e6ac575167963de",
            },
            trees = {
                ["aarch64-linux"] = "f6c3b4c74381345bc93f65f28bc354e66a9056850592cfb657c872f4e4f3fa12",
                ["aarch64-macos"] = "2a3fd34da6439d795be6e94f6a5e6c91a10f883ec455c38b66e567a87c651bb1",
                ["x86_64-linux"] = "a02712897f2403d060b5884e7a7bfd82c95c1482950cff4ea6e5583ed2f659a7",
            },
        },
        ["0.16.1"] = {
            digests = {
                ["aarch64-linux"] = "acd6f7ffcc717c5b1d701c64cfd07069998def4fc424b7213e242869c7ce1c56",
                ["aarch64-macos"] = "9bd941113c315444957d1b672214841ec5b28f7ce1929f7d515e33f051ae3580",
                ["x86_64-linux"] = "fcb1170a90dd45e267eba4f6c886153439280dba60dbc6f5fdff289d887f2cb1",
            },
            trees = {
                ["aarch64-linux"] = "c085ec3e7ab254e742e3d5ef2effaae8acb4628be7e65cf053e4f29b59735837",
                ["aarch64-macos"] = "5bb2f54a2d7df9f154afc4bfbd338f16330aec116d3fe38b475eb52928694fc8",
                ["x86_64-linux"] = "ca18a242cc2ae21efcec08aba482c69e1c328f30459e73499dbc36856f1744ee",
            },
        },
    },
}
