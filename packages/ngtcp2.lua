return {
    name = "ngtcp2",
    description = "QUIC transport library with OpenSSL support",
    homepage = "https://nghttp2.org/ngtcp2/",
    recipe_maintainers = { "tale" },
    default_license = "MIT",
    upstream = {
        github = "ngtcp2/ngtcp2",
        repository_id = 95347622,
        tag = "v{version}",
    },
    source = {
        url = "https://github.com/ngtcp2/ngtcp2/releases/download/v{version}/ngtcp2-{version}.tar.gz",
        archive = "tar.gz",
        strip_prefix = "ngtcp2-{version}",
        patches = {
            "pkgconfig-prefix-relative-dirs.patch",
        },
    },
    build = {
        backend = "custom",
        dependencies = {
            {
                package = "cmake",
                kind = "build",
            },
            {
                package = "openssl",
                kind = "link_runtime",
            },
        },
        libraries = { "lib/libngtcp2.a", "lib/libngtcp2_crypto_ossl.a" },
        steps = {
            configure = {
                {
                    "cmake",
                    "-S",
                    ".",
                    "-B",
                    "build",
                    "-DCMAKE_BUILD_TYPE=Release",
                    "-DCMAKE_INSTALL_PREFIX={prefix}",
                    "-DCMAKE_POLICY_DEFAULT_CMP0193=NEW",
                    "-DCMAKE_INSTALL_LIBDIR=lib",
                    "-DCMAKE_INSTALL_INCLUDEDIR=include",
                    "-DCMAKE_INSTALL_BINDIR=bin",
                    "-DENABLE_SHARED_LIB=OFF",
                    "-DENABLE_STATIC_LIB=ON",
                    "-DENABLE_LIB_ONLY=ON",
                    "-DBUILD_TESTING=ON",
                    "-DENABLE_OPENSSL=ON",
                    "-DOPENSSL_USE_STATIC_LIBS=ON",
                    "-DOPENSSL_ROOT_DIR={dependencies.openssl}",
                },
            },
            build = {
                { "cmake", "--build", "build", "--parallel", "{jobs}" },
            },
            check = {
                { "cmake", "--build", "build", "--target", "main", "--parallel", "{jobs}" },
                {
                    "ctest",
                    "--test-dir",
                    "build",
                    "--output-on-failure",
                    "--no-tests=error",
                    "--parallel",
                    "{jobs}",
                },
            },
            install = {
                { "cmake", "--install", "build" },
            },
        },
    },
    outputs = {},
    platforms = {
        ["aarch64-linux"] = {
            default_version = "1.27.1",
        },
        ["aarch64-macos"] = {
            default_version = "1.27.1",
        },
        ["x86_64-linux"] = {
            default_version = "1.27.1",
        },
    },
    versions = {
        ["1.27.0"] = {
            digests = {
                ["aarch64-linux"] = "de9ca2a5b23715d465af6345272155a629fff0c4cd61e2cf4d60d1605dd22f77",
                ["aarch64-macos"] = "de9ca2a5b23715d465af6345272155a629fff0c4cd61e2cf4d60d1605dd22f77",
                ["x86_64-linux"] = "de9ca2a5b23715d465af6345272155a629fff0c4cd61e2cf4d60d1605dd22f77",
            },
        },
        ["1.27.1"] = {
            digests = {
                ["aarch64-linux"] = "dc5dce3e5ac1085af046f0d2f1fd8ef8a1e84d697fdad785893c334aba3ed9f8",
                ["aarch64-macos"] = "dc5dce3e5ac1085af046f0d2f1fd8ef8a1e84d697fdad785893c334aba3ed9f8",
                ["x86_64-linux"] = "dc5dce3e5ac1085af046f0d2f1fd8ef8a1e84d697fdad785893c334aba3ed9f8",
            },
        },
    },
}
