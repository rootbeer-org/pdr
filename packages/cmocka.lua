return {
    name = "cmocka",
    description = "Unit testing framework for C with mock object support",
    homepage = "https://cmocka.org/",
    recipe_maintainers = { "tale" },
    default_license = "Apache-2.0",
    upstream = {
        git = "https://gitlab.com/cmocka/cmocka.git",
        tag = "cmocka-{version}",
    },
    source = {
        url = "https://cmocka.org/files/{major}.{minor}/cmocka-{version}.tar.xz",
        archive = "tar.xz",
        strip_prefix = "cmocka-{version}",
    },
    build = {
        backend = "custom",
        dependencies = {
            {
                package = "cmake",
                kind = "build",
            },
        },
        libraries = { "lib/libcmocka.a" },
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
                    "-DCMAKE_INSTALL_LIBDIR=lib",
                    "-DCMAKE_INSTALL_INCLUDEDIR=include",
                    "-DBUILD_SHARED_LIBS=OFF",
                    "-DWITH_EXAMPLES=OFF",
                    "-DUNIT_TESTING=ON",
                },
            },
            build = {
                { "cmake", "--build", "build", "--parallel", "{jobs}" },
            },
            check = {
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
            default_version = "2.0.4",
        },
        ["aarch64-macos"] = {
            default_version = "2.0.4",
        },
        ["x86_64-linux"] = {
            default_version = "2.0.4",
        },
    },
    versions = {
        ["2.0.3"] = {
            digests = {
                ["aarch64-linux"] = "8523d5b48d86d1e92985bc8ce3687196865a6e3fe38be92dc8c96bde9c4e421a",
                ["aarch64-macos"] = "8523d5b48d86d1e92985bc8ce3687196865a6e3fe38be92dc8c96bde9c4e421a",
                ["x86_64-linux"] = "8523d5b48d86d1e92985bc8ce3687196865a6e3fe38be92dc8c96bde9c4e421a",
            },
        },
        ["2.0.4"] = {
            digests = {
                ["aarch64-linux"] = "3791c0dbdb3f685a6f199c1f80b75a02b3eb5f43c807163eb7e684f2342a6565",
                ["aarch64-macos"] = "3791c0dbdb3f685a6f199c1f80b75a02b3eb5f43c807163eb7e684f2342a6565",
                ["x86_64-linux"] = "3791c0dbdb3f685a6f199c1f80b75a02b3eb5f43c807163eb7e684f2342a6565",
            },
        },
    },
}
