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
            default_version = "2.9.10",
        },
        ["aarch64-macos"] = {
            target = "aarch64-apple-darwin",
            default_version = "2.9.10",
        },
        ["x86_64-linux"] = {
            target = "x86_64-unknown-linux-gnu",
            default_version = "2.9.10",
        },
    },
    versions = {
        ["2.9.10"] = {
            digests = {
                ["aarch64-linux"] = "1bd35139f9c0834e9b79d251584109cbe645954262f6378de313dae527d98e2c",
                ["aarch64-macos"] = "ca251cc3a3e5372d6e3e45fe897f618b85b810996d23397d5c07c2581e7d0b85",
                ["x86_64-linux"] = "8ce63c0f2940d01c56d01c24669876398f2308ace98791f0648e882e09cb2b63",
            },
            trees = {
                ["aarch64-linux"] = "8aeb6b64eed2ac17913d097ea68ee3cd5f6fd559ce36e567585af45e6ce2d065",
                ["aarch64-macos"] = "47464ab9908d852961d8b68f0b353aa4a642e1394194d0896615d497df8a6602",
                ["x86_64-linux"] = "48c5e22e52b1b5ea0473745c917c8f7e7dcfc7e4be6fb0c05bee12b8f0b46b80",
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
