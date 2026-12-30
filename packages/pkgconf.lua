return {
    name = "pkgconf",
    aliases = { "pkg-config" },
    description = "Resolve compiler and linker flags for library dependencies",
    homepage = "https://github.com/pkgconf/pkgconf",
    recipe_maintainers = { "tale" },
    default_license = "pkgconf",
    upstream = {
        github = "pkgconf/pkgconf",
        repository_id = 4180110,
        tag = "pkgconf-{version}",
    },
    source = {
        url = "https://distfiles.ariadne.space/pkgconf/pkgconf-{version}.tar.xz",
        archive = "tar.xz",
        strip_prefix = "pkgconf-{version}",
    },
    build = {
        backend = "custom",
        steps = {
            configure = {
                {
                    "/bin/sh",
                    "./configure",
                    "--prefix={prefix}",
                    "--disable-shared",
                    "--enable-static",
                    "--with-pkg-config-dir=/usr/local/lib/pkgconfig:/usr/local/share/pkgconfig:/usr/lib/pkgconfig:/usr/share/pkgconfig",
                },
            },
            build = {
                { "make", "-j{jobs}" },
            },
            check = {
                {
                    "/usr/bin/env",
                    "-u",
                    "PKG_CONFIG_SYSROOT_DIR",
                    "-u",
                    "PKG_CONFIG_PATH",
                    "PKG_CONFIG_LIBDIR=.",
                    "/bin/sh",
                    "-c",
                    "exec make check",
                },
            },
            install = {
                { "make", "install" },
                { "/bin/ln", "-s", "pkgconf", "{prefix}/bin/pkg-config" },
            },
        },
    },
    outputs = {
        bins = { "pkgconf", "pkg-config" },
        checks = {
            { "pkgconf", "--version" },
            { "pkg-config", "--version" },
            { "pkg-config", "--atleast-pkgconfig-version={version}" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            default_version = "3.0.12",
        },
        ["aarch64-macos"] = {
            default_version = "3.0.12",
        },
        ["x86_64-linux"] = {
            default_version = "3.0.12",
        },
    },
    versions = {
        ["3.0.11"] = {
            digests = {
                ["aarch64-linux"] = "d0cd841bc8e55b9da888106c00dc256d05b7d1d8e5a46f4be4eb4c5125bd2dc4",
                ["aarch64-macos"] = "d0cd841bc8e55b9da888106c00dc256d05b7d1d8e5a46f4be4eb4c5125bd2dc4",
                ["x86_64-linux"] = "d0cd841bc8e55b9da888106c00dc256d05b7d1d8e5a46f4be4eb4c5125bd2dc4",
            },
        },
        ["3.0.12"] = {
            digests = {
                ["aarch64-linux"] = "0f97be8a3e716e5fb8b9269dc66585a5904a51e85086c160d37d4d5f7cd1c2df",
                ["aarch64-macos"] = "0f97be8a3e716e5fb8b9269dc66585a5904a51e85086c160d37d4d5f7cd1c2df",
                ["x86_64-linux"] = "0f97be8a3e716e5fb8b9269dc66585a5904a51e85086c160d37d4d5f7cd1c2df",
            },
        },
    },
}
