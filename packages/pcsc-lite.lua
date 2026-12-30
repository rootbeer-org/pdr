return {
    name = "pcsc-lite",
    description = "Talk to smart cards through the PC/SC interface",
    homepage = "https://pcsclite.apdu.fr/",
    recipe_maintainers = { "tale" },
    default_license = "BSD-3-Clause",
    upstream = {
        github = "LudovicRousseau/PCSC",
        repository_id = 33737168,
    },
    source = {
        url = "https://pcsclite.apdu.fr/files/pcsc-lite-{version}.tar.xz",
        archive = "tar.xz",
        strip_prefix = "pcsc-lite-{version}",
    },
    build = {
        backend = "custom",
        dependencies = {
            { package = "meson", kind = "build" },
            { package = "ninja", kind = "build" },
            { package = "flex", kind = "build" },
            { package = "pkgconf", kind = "build" },
            {
                -- libudev-zero lets pcscd notice readers without udevd or systemd.
                package = "libudev-zero",
                kind = "link",
            },
        },
        -- Static only, since the client talks to whichever pcscd the host runs
        -- and builds that link it need no run-path.
        libraries = { "lib/libpcsclite.a" },
        steps = {
            configure = {
                {
                    "meson",
                    "setup",
                    "build",
                    "--prefix={prefix}",
                    "--libdir=lib",
                    "--buildtype=release",
                    "--default-library=static",
                    "--wrap-mode=nodownload",
                    "-Dlibsystemd=false",
                    "-Dpolkit=false",
                    "-Dlibudev=true",
                },
            },
            build = {
                { "meson", "compile", "-C", "build", "-j", "{jobs}" },
            },
            install = {
                { "meson", "install", "-C", "build" },
            },
        },
    },
    outputs = {},
    platforms = {
        ["aarch64-linux"] = {
            default_version = "2.5.6",
        },
        ["x86_64-linux"] = {
            default_version = "2.5.6",
        },
    },
    versions = {
        ["2.5.5"] = {
            digests = {
                ["aarch64-linux"] = "388142b5908763afacbe8fff25f50f025c30a45697e1314e0a113f2e7e6eee4d",
                ["x86_64-linux"] = "388142b5908763afacbe8fff25f50f025c30a45697e1314e0a113f2e7e6eee4d",
            },
        },
        ["2.5.6"] = {
            digests = {
                ["aarch64-linux"] = "4ad7f7a59008f3fc1b9aa13e258794835c0b0f24427e33a93d02b45e4f76a71a",
                ["x86_64-linux"] = "4ad7f7a59008f3fc1b9aa13e258794835c0b0f24427e33a93d02b45e4f76a71a",
            },
        },
    },
}
