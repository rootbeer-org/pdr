return {
    name = "krb5",
    description = "MIT Kerberos network authentication libraries and tools",
    homepage = "https://web.mit.edu/kerberos/",
    recipe_maintainers = { "tale" },
    default_license = "MIT",
    upstream = {
        github = "krb5/krb5",
        tag = "krb5-{version}-final",
    },
    -- Built from the top level so upstream commits apply as published.
    source = {
        url = "https://kerberos.org/dist/krb5/{major}.{minor}/krb5-{version}.tar.gz",
        mirrors = { "https://web.mit.edu/kerberos/dist/krb5/{major}.{minor}/krb5-{version}.tar.gz" },
        archive = "tar.gz",
        strip_prefix = "krb5-{version}",
    },
    build = {
        backend = "custom",
        dependencies = {
            {
                package = "byacc",
                kind = "build",
            },
            {
                package = "pkgconf",
                kind = "build",
            },
            {
                package = "openssl",
                kind = "link_runtime",
            },
            {
                package = "keyutils",
                kind = "link",
            },
            {
                package = "libedit",
                kind = "link",
            },
            {
                package = "ncurses",
                kind = "link_runtime",
            },
            {
                package = "cmocka",
                kind = "link",
            },
        },
        libraries = {
            "lib/libkrb5.{shared_extension}",
            "lib/libk5crypto.{shared_extension}",
            "lib/libkrb5support.{shared_extension}",
            "lib/libcom_err.{shared_extension}",
            "lib/libgssapi_krb5.{shared_extension}",
        },
        steps = {
            configure = {
                {
                    "sh",
                    "src/configure",
                    "--prefix={prefix}",
                    "--sysconfdir=/etc",
                    "--localstatedir=/var",
                    "--disable-rpath",
                    "--without-system-verto",
                    "--without-ldap",
                    "--without-lmdb",
                    "--with-libedit",
                    "--with-crypto-impl=openssl",
                    -- k5tls fails against OpenSSL 4.0 on the 1.22 branch; master fixes it in
                    -- f5bbfa48 and 5e4e8452. Restore openssl once a release carries them.
                    -- Its plugins (and PKINIT and SPAKE) load from the compiled-in /lib/krb5/plugins,
                    -- which a relocated store never provides, until krb5.conf sets plugin_base_dir.
                    "--with-tls-impl=no",
                    -- Keeps hosts with and without python3 on the same test suite; the Python tests
                    -- would need a pinned interpreter.
                    "PYTHON=false",
                    -- glibc 2.34 moved the resolver into libc, and linking libresolv.so.2 would fail
                    -- the runtime audit.
                    "ac_cv_lib_resolv_main=no",
                    -- libedit is static, so its terminal library must be linked explicitly.
                    "LIBS=-lncurses",
                },
            },
            build = {
                { "make", "-j{jobs}" },
            },
            check = {
                -- check-unix-ctxprf runs a Python test without HAVE_PYTHON, unlike the rest;
                -- upstream still has this on master.
                { "make", "check", "PYTHON=true" },
            },
            install = {
                { "make", "install" },
            },
        },
    },
    outputs = {
        bins = {
            "kinit",
            "klist",
            "kdestroy",
            "kvno",
            "kpasswd",
            "kswitch",
            "ktutil",
            "kadmin",
            "krb5-config",
        },
        checks = {
            { "klist", "-V" },
            { "krb5-config", "--version" },
            { "krb5-config", "--libs", "gssapi" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            default_version = "1.22.4",
        },
        ["x86_64-linux"] = {
            default_version = "1.22.4",
        },
    },
    versions = {
        ["1.22.3"] = {
            digests = {
                ["aarch64-linux"] = "fe90af8441ad9fa9b064b8e53077cefb782a96f8a68276b031dc54af1789ff0b",
                ["x86_64-linux"] = "fe90af8441ad9fa9b064b8e53077cefb782a96f8a68276b031dc54af1789ff0b",
            },
        },
        ["1.22.4"] = {
            digests = {
                ["aarch64-linux"] = "f5e132ab96875c4baeadaa14073ee90c10af30da69c1be931a19410fd47cd06d",
                ["x86_64-linux"] = "f5e132ab96875c4baeadaa14073ee90c10af30da69c1be931a19410fd47cd06d",
            },
        },
    },
}
