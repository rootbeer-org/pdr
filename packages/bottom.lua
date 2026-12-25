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
            default_version = "0.16.0",
        },
        ["aarch64-macos"] = {
            target = "aarch64-apple-darwin",
            default_version = "0.16.0",
        },
        ["x86_64-linux"] = {
            target = "x86_64-unknown-linux-musl",
            default_version = "0.16.0",
        },
    },
    versions = {
        ["0.15.0"] = {
            digests = {
                ["aarch64-linux"] = "78e03e96d02e946be1f94066cd78f1adc3bb8c0db5f53fdf24d70a3ab351e05c",
                ["aarch64-macos"] = "6d83c9eba811dd139392fa5b04baa75225c6aa120dad36a070e636660db023fd",
                ["x86_64-linux"] = "c66d6a0148102f107800919cd0ff6cce8767ae998f3c954b72e37a7f769e3ae2",
            },
        },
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
    },
}
