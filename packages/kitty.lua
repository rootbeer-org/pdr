return {
    name = "kitty",
    description = "GPU-accelerated terminal emulator",
    homepage = "https://sw.kovidgoyal.net/kitty/",
    recipe_maintainers = { "tale" },
    default_license = "GPL-3.0-only",
    upstream = {
        github = "kovidgoyal/kitty",
        repository_id = 71056775,
        tag = "v{version}",
    },
    platforms = {
        ["aarch64-linux"] = {
            target = "arm64",
            default_version = "0.51.1",
            prebuilt = {
                github = "kovidgoyal/kitty",
                tag = "v{version}",
                asset = "kitty-{version}-{target}.txz",
            },
            outputs = {
                bins = {
                    kitten = "bin/kitten",
                    kitty = "bin/kitty",
                },
                host = {
                    "libX11-xcb.so.1",
                    "libX11.so.6",
                    "libXcursor.so.1",
                    "libbrotlicommon.so.1",
                    "libdbus-1.so.3",
                    "libfontconfig.so.1",
                    "libiconv.so.2",
                    "libpanelw.so.6",
                    "libpcre2-8.so.0",
                    "libsqlite3.so",
                    "libuuid.so.1",
                    "libwayland-client.so.0",
                    "libxcb-xkb.so.1",
                    "libxcb.so.1",
                },
                checks = {
                    { "kitty", "--version" },
                    { "kitten", "--version" },
                },
            },
        },
        ["aarch64-macos"] = {
            default_version = "0.51.1",
            prebuilt = {
                github = "kovidgoyal/kitty",
                tag = "v{version}",
                asset = "kitty-{version}.dmg",
                mirror = true,
            },
            outputs = {
                bins = {
                    kitten = "kitty.app/Contents/MacOS/kitten",
                    kitty = "kitty.app/Contents/MacOS/kitty",
                },
                apps = {
                    ["kitty.app"] = "kitty.app",
                },
                host = {
                    "@executable_path/../Frameworks/libexpat.1.dylib",
                    "@executable_path/../Frameworks/liblzma.5.dylib",
                    "@executable_path/../Frameworks/libsqlite3.dylib",
                },
                checks = {
                    { "kitty", "--version" },
                    { "kitten", "--version" },
                },
            },
        },
        ["x86_64-linux"] = {
            target = "x86_64",
            default_version = "0.51.1",
            prebuilt = {
                github = "kovidgoyal/kitty",
                tag = "v{version}",
                asset = "kitty-{version}-{target}.txz",
            },
            outputs = {
                bins = {
                    kitten = "bin/kitten",
                    kitty = "bin/kitty",
                },
                host = {
                    "libX11-xcb.so.1",
                    "libX11.so.6",
                    "libXcursor.so.1",
                    "libbrotlicommon.so.1",
                    "libdbus-1.so.3",
                    "libfontconfig.so.1",
                    "libiconv.so.2",
                    "libpanelw.so.6",
                    "libpcre2-8.so.0",
                    "libsqlite3.so",
                    "libuuid.so.1",
                    "libwayland-client.so.0",
                    "libxcb-xkb.so.1",
                    "libxcb.so.1",
                },
                checks = {
                    { "kitty", "--version" },
                    { "kitten", "--version" },
                },
            },
        },
    },
    versions = {
        ["0.51.0"] = {
            digests = {
                ["aarch64-linux"] = "2a3eab469c37b548c5ceecff4b500a5b6b5c50f99cc17e0213e06a4c9662d31a",
                ["aarch64-macos"] = "e7d51ec9f1978ff2fee61647b6f7eb59530e06d9bb1af876b00357ca7779638d",
                ["x86_64-linux"] = "c285daaf1b699997614939c8d1cd92dd8b99302ff12f18efcc3f69382aa72b1d",
            },
            trees = {
                ["aarch64-linux"] = "eeb325138be8b57d7bae18599a1970ab35fdb745ea3cb8890e4f7fc4df17fa26",
                ["aarch64-macos"] = "16ad12cc6a37fd0f36f7d27d43299295c596b22b5dd54386ea4bbfb2f72fc9fa",
                ["x86_64-linux"] = "4ad2951013b3678df3178181382cfd4690db91e535d4cd778d92b8645a8cf507",
            },
        },
        ["0.51.1"] = {
            digests = {
                ["aarch64-linux"] = "9c3e8e38a5068c511e3a94e065cbd2c5af4922d76d2d205d5084018e8572648d",
                ["aarch64-macos"] = "7a1c492103d7e5ff825351bdda1833bdf6f95d33da9e1ae22e52f61cc5ec013e",
                ["x86_64-linux"] = "d309be978f017dbdcccae175d281092fefe7c8bc64478fa620581604ab0b53c0",
            },
            trees = {
                ["aarch64-linux"] = "4d064a66a41e895793904219bacc7163e4757448b47865fc72552aa5013dcf0f",
                ["aarch64-macos"] = "2c2a8e4a77c02b23094353681f138c0a9c351e01bb9fd89d11a8d14109ab9c5c",
                ["x86_64-linux"] = "021a8b69176317eaedc784aa635fe89414ce942a7ff3a48eb8244666aa57fbb4",
            },
        },
    },
}
