return {
    name = "fontconfig",
    description = "Font configuration and matching library",
    homepage = "https://www.freedesktop.org/wiki/Software/fontconfig/",
    recipe_maintainers = { "tale" },
    default_license = "HPND-sell-variant",
    upstream = {
        git = "https://gitlab.freedesktop.org/fontconfig/fontconfig.git",
        tag = "{version}",
    },
    source = {
        url = "https://gitlab.freedesktop.org/api/v4/projects/890/packages/generic/fontconfig/{version}/fontconfig-{version}.tar.xz",
        archive = "tar.xz",
        strip_prefix = "fontconfig-{version}",
    },
    build = {
        backend = "custom",
        dependencies = {
            {
                package = "pkgconf",
                kind = "build",
            },
            {
                package = "gperf",
                kind = "build",
            },
            -- freetype's pkg-config file requires these, so configure needs them to find freetype.
            {
                package = "zlib",
                kind = "link_runtime",
            },
            {
                package = "libpng",
                kind = "link_runtime",
            },
            {
                package = "bzip2",
                kind = "link_runtime",
            },
            {
                package = "brotli",
                kind = "link_runtime",
            },
            {
                package = "freetype",
                kind = "link_runtime",
            },
            {
                package = "libxml2",
                kind = "link_runtime",
            },
        },
        libraries = {
            "lib/libfontconfig.a",
            "lib/libfontconfig.{shared_extension}",
        },
        -- The check suite writes under /tmp, which the build sandbox forbids.
        steps = {
            configure = {
                {
                    "/bin/sh",
                    "./configure",
                    "--prefix={prefix}",
                    "--enable-static",
                    "--enable-shared",
                    "--disable-docs",
                    "--disable-nls",
                    "--disable-cache-build",
                    -- The catalog's expat is static and not position-independent, so it can't go in a shared library.
                    "--enable-libxml2",
                    "--sysconfdir={prefix}/etc",
                    "--localstatedir={prefix}/var",
                    "--with-default-fonts=/usr/share/fonts",
                    "--with-add-fonts=/System/Library/Fonts,/Library/Fonts,/usr/local/share/fonts",
                },
            },
            build = {
                { "make", "-j{jobs}" },
            },
            install = {
                { "make", "install" },
            },
        },
    },
    outputs = {
        bins = {
            "fc-cache",
            "fc-cat",
            "fc-conflist",
            "fc-list",
            "fc-match",
            "fc-pattern",
            "fc-query",
            "fc-scan",
            "fc-validate",
        },
        checks = {
            { "fc-list", "--version" },
            { "fc-match", "sans" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            default_version = "2.19.0",
        },
        ["aarch64-macos"] = {
            default_version = "2.19.0",
        },
        ["x86_64-linux"] = {
            default_version = "2.19.0",
        },
    },
    versions = {
        ["2.18.4"] = {
            digests = {
                ["aarch64-linux"] = "95013637eff5f81d4871dd16cd098c273264c16d0f9f0b27cc43b81b2794bee3",
                ["aarch64-macos"] = "95013637eff5f81d4871dd16cd098c273264c16d0f9f0b27cc43b81b2794bee3",
                ["x86_64-linux"] = "95013637eff5f81d4871dd16cd098c273264c16d0f9f0b27cc43b81b2794bee3",
            },
        },
        ["2.19.0"] = {
            digests = {
                ["aarch64-linux"] = "726aa8ef573c08ae3a721ed537dea45070bd23f531b369a5b65034f4e3553227",
                ["aarch64-macos"] = "726aa8ef573c08ae3a721ed537dea45070bd23f531b369a5b65034f4e3553227",
                ["x86_64-linux"] = "726aa8ef573c08ae3a721ed537dea45070bd23f531b369a5b65034f4e3553227",
            },
        },
    },
}
