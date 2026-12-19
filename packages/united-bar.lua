return {
    name = "united-bar",
    description = "Menu bar app that tracks the United flight you are on",
    homepage = "https://github.com/tale/united-bar",
    recipe_maintainers = { "tale" },
    default_license = "MIT",
    upstream = {
        github = "tale/united-bar",
        repository_id = 1350155828,
        tag = "v{version}",
    },
    prebuilt = {
        github = "tale/united-bar",
        tag = "v{version}",
        asset = "united-bar-{tag}-aarch64-macos.zip",
    },
    outputs = {
        apps = {
            ["United Bar.app"] = "United Bar.app",
        },
    },
    platforms = {
        ["aarch64-macos"] = {
            default_version = "1.0.0",
        },
    },
    versions = {
        ["1.0.0"] = {
            digests = {
                ["aarch64-macos"] = "f3c8e59f00b75e741de5f32309413ca25bc481ae7be4c62b9d485053445af661",
            },
            trees = {
                ["aarch64-macos"] = "352747090e1168f3ae4140b1d7929d7802fcf9ba6271bfa4c753296221f2bfe5",
            },
        },
    },
}
