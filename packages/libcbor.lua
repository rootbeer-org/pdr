return {
    name = "libcbor",
    description = "CBOR protocol implementation for C",
    homepage = "https://github.com/PJK/libcbor",
    recipe_maintainers = { "tale" },
    default_license = "MIT",
    upstream = {
        github = "PJK/libcbor",
        repository_id = 28867623,
        tag = "v{version}",
    },
    source = {
        url = "https://github.com/PJK/libcbor/archive/refs/tags/v{version}.tar.gz",
        archive = "tar.gz",
        strip_prefix = "libcbor-{version}",
    },
    build = {
        backend = "custom",
        dependencies = {
            {
                package = "cmake",
                kind = "build",
            },
            {
                package = "cmocka",
                kind = "link",
            },
        },
        libraries = { "lib/libcbor.a" },
        steps = {
            configure = {
                {
                    "cmake",
                    "-S",
                    ".",
                    "-B",
                    -- libcbor ships a Bazel BUILD file, which a build/ directory collides with on
                    -- case-insensitive macOS.
                    "output",
                    "-DCMAKE_BUILD_TYPE=Release",
                    "-DCMAKE_INSTALL_PREFIX={prefix}",
                    "-DCMAKE_INSTALL_LIBDIR=lib",
                    "-DCMAKE_INSTALL_INCLUDEDIR=include",
                    "-DCMAKE_POSITION_INDEPENDENT_CODE=ON",
                    "-DBUILD_SHARED_LIBS=OFF",
                    "-DWITH_EXAMPLES=OFF",
                    "-DWITH_TESTS=ON",
                    "-DSANITIZE=OFF",
                    -- Release builds default to LTO, which would put bitcode in the static archive.
                    "-DCMAKE_INTERPROCEDURAL_OPTIMIZATION_RELEASE=OFF",
                },
            },
            build = {
                { "cmake", "--build", "output", "--parallel", "{jobs}" },
            },
            check = {
                {
                    "ctest",
                    "--test-dir",
                    "output",
                    "--output-on-failure",
                    "--no-tests=error",
                    "--parallel",
                    "{jobs}",
                },
            },
            install = {
                { "cmake", "--install", "output" },
            },
        },
    },
    outputs = {},
    platforms = {
        ["aarch64-linux"] = {
            default_version = "0.15.1",
        },
        ["aarch64-macos"] = {
            default_version = "0.15.1",
        },
        ["x86_64-linux"] = {
            default_version = "0.15.1",
        },
    },
    versions = {
        ["0.15.0"] = {
            digests = {
                ["aarch64-linux"] = "c94145d3c22e67cff9a3325dc036b4545a49a42231553995be4947d52cf2ef57",
                ["aarch64-macos"] = "c94145d3c22e67cff9a3325dc036b4545a49a42231553995be4947d52cf2ef57",
                ["x86_64-linux"] = "c94145d3c22e67cff9a3325dc036b4545a49a42231553995be4947d52cf2ef57",
            },
        },
        ["0.15.1"] = {
            digests = {
                ["aarch64-linux"] = "c91d9ecbb5c85a019a0529350e5fc6c9b93375f39ae16b337059ca4fa520bc53",
                ["aarch64-macos"] = "c91d9ecbb5c85a019a0529350e5fc6c9b93375f39ae16b337059ca4fa520bc53",
                ["x86_64-linux"] = "c91d9ecbb5c85a019a0529350e5fc6c9b93375f39ae16b337059ca4fa520bc53",
            },
        },
    },
}
