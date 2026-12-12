return {
    name = "node",
    description = "JavaScript runtime built on V8",
    homepage = "https://nodejs.org",
    recipe_maintainers = { "tale" },
    default_license = "MIT",
    upstream = {
        github = "nodejs/node",
        repository_id = 27193779,
        tag = "v{version}",
        -- Odd majors are short-lived releases, not LTS lines.
        exclude_tags = { "v[13579].*", "v[1-9][13579].*" },
        lines = { by = "major", keep = 2 },
    },
    prebuilt = {
        url = "https://nodejs.org/dist/v{version}/node-v{version}-{target}.tar.xz",
        install = {
            Archive = {
                format = "TarXz",
                strip_prefix = "node-v{version}-{target}",
            },
        },
        steps = {
            -- npm's bash completion hardcodes /bin/bash, which the scan rejects.
            install = {
                { "rm", "-f", "lib/node_modules/npm/lib/utils/completion.sh" },
            },
        },
    },
    outputs = {
        bins = { "node", "npm", "npx" },
        -- Upstream's Linux binaries load the host's libatomic.
        host = { "libatomic.so.1" },
        checks = {
            { "node", "--version" },
            { "node", "-e", "console.log(1+1)" },
            { "npm", "--version" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            target = "linux-arm64",
            default_version = "26.15.0",
        },
        ["aarch64-macos"] = {
            target = "darwin-arm64",
            default_version = "26.15.0",
        },
        ["x86_64-linux"] = {
            target = "linux-x64",
            default_version = "26.15.0",
        },
    },
    versions = {
        ["24.24.0"] = {
            digests = {
                ["aarch64-linux"] = "1d72b6c0f94bed300f455af7a57c373b1b899cf6768c51176b336a200db5de31",
                ["aarch64-macos"] = "b44dda7ea8b483f634fc68905757ce3f75f20a52467d748a12dfc364eb605960",
                ["x86_64-linux"] = "e18f625c59096773a08eabc889e41a9b44a265478ca3ad36441b66f8216dde17",
            },
            trees = {
                ["aarch64-linux"] = "f800c18b00c29b04783c522818f6c6dde81a2ed8b8873eb88c4f5467e7797bdd",
                ["aarch64-macos"] = "8da72deb89d83c7e6fda17b0ee01b62cf8e5b7d25aa489301b5db12abc11979b",
                ["x86_64-linux"] = "3ff32274e3d6b5cecd9443585f27119cfe16f4408668228f2620d1edd121a5de",
            },
        },
        ["26.15.0"] = {
            digests = {
                ["aarch64-linux"] = "9e5b85bcf94d014fa1790a3215f9d72974ad5832fa9f9b9459fa01d415fd30af",
                ["aarch64-macos"] = "301ba5407ac685098145d542eebcba79937595064d4b65a57a94321821c2cf1f",
                ["x86_64-linux"] = "8cca2e7a67e8e7d21ba7929638b18c5ad1c77a3229c1105b687dd1522b7c3fc6",
            },
            trees = {
                ["aarch64-linux"] = "09fd0c3df79a6f2e8d885e3b0975f2680b559dc46babce122a592e2ec23e055d",
                ["aarch64-macos"] = "8b6d6dc9812fba1edb4d9d66750aea333c7cd17c0bdecdc4a2f6c270920aff52",
                ["x86_64-linux"] = "7f4f95d46bf485534560519b678f83420cdec401c316c978cf50cd675086f86f",
            },
        },
    },
}
