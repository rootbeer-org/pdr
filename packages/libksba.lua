return {
    name = "libksba",
    description = "X.509 and CMS library used by GnuPG",
    homepage = "https://gnupg.org/software/libksba/",
    recipe_maintainers = { "tale" },
    default_license = "LGPL-3.0-or-later OR GPL-2.0-or-later",
    upstream = {
        listing = "https://www.gnupg.org/ftp/gcrypt/libksba/",
        tag = "libksba-{version}.tar.bz2",
    },
    source = {
        url = "https://www.gnupg.org/ftp/gcrypt/libksba/{tag}",
        archive = "tar.bz2",
        strip_prefix = "libksba-{version}",
    },
    build = {
        backend = "custom",
        dependencies = {
            {
                package = "rb-unpack",
                kind = "build",
            },
            {
                package = "libgpg-error",
                kind = "link_runtime",
            },
        },
        libraries = { "lib/libksba.{shared_extension}" },
        steps = {
            configure = {
                {
                    "/bin/sh",
                    "./configure",
                    "--prefix={prefix}",
                    "--disable-doc",
                },
            },
            build = {
                { "make", "-j{jobs}" },
            },
            check = {
                { "make", "check" },
            },
            install = {
                { "make", "install" },
            },
        },
    },
    outputs = {},
    platforms = {
        ["aarch64-linux"] = {
            default_version = "1.9.2",
        },
        ["aarch64-macos"] = {
            default_version = "1.9.2",
        },
        ["x86_64-linux"] = {
            default_version = "1.9.2",
        },
    },
    versions = {
        ["1.9.1"] = {
            digests = {
                ["aarch64-linux"] = "9afdd398b4a076735e1e7fd29c7f6e7670b6c382aee2d3a55aa937b283f43e5b",
                ["aarch64-macos"] = "9afdd398b4a076735e1e7fd29c7f6e7670b6c382aee2d3a55aa937b283f43e5b",
                ["x86_64-linux"] = "9afdd398b4a076735e1e7fd29c7f6e7670b6c382aee2d3a55aa937b283f43e5b",
            },
        },
        ["1.9.2"] = {
            digests = {
                ["aarch64-linux"] = "c7e7cf0fa8c556bcd80758bf2dc842bc023fd07461ea684789029db4252c1122",
                ["aarch64-macos"] = "c7e7cf0fa8c556bcd80758bf2dc842bc023fd07461ea684789029db4252c1122",
                ["x86_64-linux"] = "c7e7cf0fa8c556bcd80758bf2dc842bc023fd07461ea684789029db4252c1122",
            },
        },
    },
}
