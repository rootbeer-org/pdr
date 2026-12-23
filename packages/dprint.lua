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
            default_version = "0.67.2",
        },
        ["aarch64-macos"] = {
            target = "aarch64-apple-darwin",
            default_version = "0.67.2",
        },
        ["x86_64-linux"] = {
            target = "x86_64-unknown-linux-musl",
            default_version = "0.67.2",
        },
    },
    versions = {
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
        ["0.67.2"] = {
            digests = {
                ["aarch64-linux"] = "24a602ae1701e611dfb1874535e5e0d59e0a6b22d005a6f07efc70b9230d8006",
                ["aarch64-macos"] = "81af5adc3d9e5a18a039946b5f2e8ae2f3f429e91b908a7c42b9ef7a962d653e",
                ["x86_64-linux"] = "55a55786eda77ab603625169322bdc7d37c8de692adc70886724ee64fb78e269",
            },
            trees = {
                ["aarch64-linux"] = "89a65d64479549227f588d7b9c5d212a3171976705af483856018f9101da71ab",
                ["aarch64-macos"] = "d8436cfe39ae0e71b289e13f0d95fa9f65ef4936769f9566ff3368e2f6ececb4",
                ["x86_64-linux"] = "1e3c82775ef23105f1281dc6f84475548bf100d650b897f259c7f2bb4d7b5b05",
            },
        },
    },
}
