return {
    name = "deno",
    description = "JavaScript and TypeScript runtime",
    homepage = "https://deno.com",
    recipe_maintainers = { "tale" },
    default_license = "MIT",
    upstream = {
        github = "denoland/deno",
        repository_id = 133442384,
        tag = "v{version}",
    },
    prebuilt = {
        github = "denoland/deno",
        tag = "v{version}",
        asset = "deno-{target}.zip",
    },
    outputs = {
        bins = { "deno" },
        checks = {
            { "deno", "--version" },
            { "deno", "eval", "console.log(1+1)" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            target = "aarch64-unknown-linux-gnu",
            default_version = "2.9.9",
        },
        ["aarch64-macos"] = {
            target = "aarch64-apple-darwin",
            default_version = "2.9.9",
        },
        ["x86_64-linux"] = {
            target = "x86_64-unknown-linux-gnu",
            default_version = "2.9.9",
        },
    },
    versions = {
        ["2.9.8"] = {
            digests = {
                ["aarch64-linux"] = "d49596c20b9788cf8f5d8ddf644103d4bde56ed239753f0bdb92ba9361d51905",
                ["aarch64-macos"] = "9f0bf660393da2eaff044cdc7444cb08c73f235849b61d224d825a194ce7c98e",
                ["x86_64-linux"] = "e890975bc2549807bbcc0b584ffafda72cc7c93349dd99c80483dd784f6c4609",
            },
            trees = {
                ["aarch64-linux"] = "eda18205faa5d6246f3103e1bb603c2deffc8415d4e3a200a16a1fa60c86083e",
                ["aarch64-macos"] = "429ef334a451161e87b0da1cce9000e38ab3ec5dfcf9e3931c32da8ba43e0713",
                ["x86_64-linux"] = "98620a83611ff6be839c3b94f76e031676d6177046c6afe7d5df28be27dc20fa",
            },
        },
        ["2.9.9"] = {
            digests = {
                ["aarch64-linux"] = "038787cef2029b4c8260abfea17bbfd7b7af2d62e023d4d629d0006848c36df1",
                ["aarch64-macos"] = "09a92f9c78ae8f6215631156dd5585f038aa81f9e20d185d6f8a7dcfe925e17f",
                ["x86_64-linux"] = "96d071a7efe3104f3aab665ea4cfd7be8268a9b0e1ecdb4648b0108da91dd909",
            },
            trees = {
                ["aarch64-linux"] = "bc24b5dc2c4b9164c2aa6ba30351e7f0a8b575f550b46b6b75870255f637c1e8",
                ["aarch64-macos"] = "03132af2a0ba5c268bdbe4a5bacfe677d1d13de88e008f97032e5ad3e336e671",
                ["x86_64-linux"] = "92dd6d9ea9da9ce28bd63de9fa67383702f4a9fb1c11d9e0e1ab401cc18898ef",
            },
        },
    },
}
