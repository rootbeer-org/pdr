return {
    name = "dprint",
    description = "Format source files with configurable plugins",
    homepage = "https://dprint.dev/",
    recipe_maintainers = { "tale" },
    default_license = "MIT",
    upstream = {
        github = "dprint/dprint",
        repository_id = 192136193,
        tag = "{version}",
    },
    prebuilt = {
        github = "dprint/dprint",
        tag = "{version}",
        asset = "dprint-{target}.zip",
    },
    outputs = {
        bins = { "dprint" },
        checks = {
            { "dprint", "--version" },
            { "dprint", "help" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            target = "aarch64-unknown-linux-musl",
            default_version = "0.67.1",
        },
        ["aarch64-macos"] = {
            target = "aarch64-apple-darwin",
            default_version = "0.67.1",
        },
        ["x86_64-linux"] = {
            target = "x86_64-unknown-linux-musl",
            default_version = "0.67.1",
        },
    },
    versions = {
        ["0.66.3"] = {
            digests = {
                ["aarch64-linux"] = "f6e0c7072a760911851232dc7e1d7b33eed4dd507a4f90892f21eaea05cbeb98",
                ["aarch64-macos"] = "7a02f05da0df1604dafa796bf0ad59dc124d83a47721ccbb6841c9682925e34c",
                ["x86_64-linux"] = "ad0e7135fb82201352437aac13064396cd90e68421c43c2bde57b9d6bb5a9bd8",
            },
            trees = {
                ["aarch64-linux"] = "ea6460fa59992d6e9d486e5830eccd5f9ad6589afc1f25050bd84dce9584a273",
                ["aarch64-macos"] = "c541dc971078a2d978a8655c751592ab94dd4cb3cb04a342ba12a6ef9f8d90d3",
                ["x86_64-linux"] = "8d9f66c429b37d416c4475e044055f797ce2709dd6c68505bc0c1f6bcade9e05",
            },
        },
        ["0.67.1"] = {
            digests = {
                ["aarch64-linux"] = "5a6e9839d32578c2e723d847408343ca887c6c9795c7421b39384f9fe239112c",
                ["aarch64-macos"] = "49ff75bcaf8060fe291b9b10cb96ccf1e1aacaaf91e3a6c532a37620b0ef3dba",
                ["x86_64-linux"] = "a93bcc0748dbcbed274d123bbbee415247e06a118157963e54e069588ca8bbb0",
            },
            trees = {
                ["aarch64-linux"] = "f72e9c2be457d4fd1e239852c0453f57c78725bf77e150dc36c6eabb2a5aa678",
                ["aarch64-macos"] = "06e0306882986bd57ffd7736a6c859c36b56ba9fb93066f97830b3a134a7d1ab",
                ["x86_64-linux"] = "ee2aadc0139d685288b388ec58de59aa5b963b5deef98bf91a279ef5c7be578f",
            },
        },
    },
}
