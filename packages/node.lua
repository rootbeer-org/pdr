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
            default_version = "26.15.1",
        },
        ["aarch64-macos"] = {
            target = "darwin-arm64",
            default_version = "26.15.1",
        },
        ["x86_64-linux"] = {
            target = "linux-x64",
            default_version = "26.15.1",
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
        ["26.15.1"] = {
            digests = {
                ["aarch64-linux"] = "47740c479c839dec174bfffccda8207540211c4d33031759fa168472f2fa6420",
                ["aarch64-macos"] = "6c0bb15defe2f5ce840456c1fbb47a9e53a5783ae6a6da0014b73bb81f0d2d20",
                ["x86_64-linux"] = "382e7f8a496c242fcfa2063d23d7904cb5b0629a6cb059e26548f047511e41ae",
            },
            trees = {
                ["aarch64-linux"] = "1e960d2ac6a75d3f35fe84351cc81d4575b6b891d34d25370a982631674978a3",
                ["aarch64-macos"] = "1c4893ae65f37a848a0db29e87cdd46c7b435c10becdb6bfcb3ae0aa8289d207",
                ["x86_64-linux"] = "fd4ca2af1764b9d8ab85e34514b3a3630882cca43061e86ab88ca068cc219adc",
            },
        },
    },
}
