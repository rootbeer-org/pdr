return {
    name = "uv",
    description = "Manage Python projects, tools, and environments",
    homepage = "https://docs.astral.sh/uv/",
    recipe_maintainers = { "tale" },
    default_license = "MIT OR Apache-2.0",
    upstream = {
        github = "astral-sh/uv",
        repository_id = 699532645,
        tag = "{version}",
    },
    prebuilt = {
        github = "astral-sh/uv",
        tag = "{version}",
        asset = "uv-{target}.tar.gz",
    },
    outputs = {
        bins = { "uv", "uvx" },
        checks = {
            { "uv", "--version" },
            { "uvx", "--version" },
            { "uv", "python", "list", "--only-installed", "--offline" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            target = "aarch64-unknown-linux-musl",
            default_version = "0.14.0",
        },
        ["aarch64-macos"] = {
            target = "aarch64-apple-darwin",
            default_version = "0.14.0",
        },
        ["x86_64-linux"] = {
            target = "x86_64-unknown-linux-musl",
            default_version = "0.14.0",
        },
    },
    versions = {
        ["0.13.17"] = {
            digests = {
                ["aarch64-linux"] = "3dbbf7b37a9d0af4522ac710a56b76217ee99679f4aded4b1ceb6f72ee37d825",
                ["aarch64-macos"] = "12d7e5283a4107716389940d8b7b9eff3e5e8152edf3cf51b26d3a7b6736b4ab",
                ["x86_64-linux"] = "fc144c577172cbfa374cba6d7c5495007e9d176cc8eea57b028797e8cce817d5",
            },
            trees = {
                ["aarch64-linux"] = "579e01071b3ee9a2b44143bed7b560e6fdb93236e570468c22860fa511f83370",
                ["aarch64-macos"] = "18a2da8e0eef21644e38517d928f381949bdd703c207599dd5d160f9bc135da4",
                ["x86_64-linux"] = "86a520db1698f86407221b0e7aca67ed691e578c853470eb54e374929a57f470",
            },
        },
        ["0.14.0"] = {
            digests = {
                ["aarch64-linux"] = "b2e6fd5c9810c7a510850c23d53b673c46c38cbdf88c20c20a4e2f2fcc6c699c",
                ["aarch64-macos"] = "9f29a3f22aff771cb5695eb5e3f77e359177e6d09ea0278b0aa3928ec6b63fb1",
                ["x86_64-linux"] = "faea6f7a44be208b108a0356a889cad02491e558920276c8622cf8c9d2caca08",
            },
            trees = {
                ["aarch64-linux"] = "91f6393af480d17040e23ff1808475cd684e7535439d055734221bb20b0d2ab8",
                ["aarch64-macos"] = "0f1b1de3abe7cc59612801fdc67bd22906cb5b45f815505143516c404ab53dbb",
                ["x86_64-linux"] = "b5924b96c7316c1da0f7bacdeb6443f1618504ebdfb349a6816cc98a40a33549",
            },
        },
    },
}
