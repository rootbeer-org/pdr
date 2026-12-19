return {
    name = "cmake",
    description = "Configure, build, test, and package software",
    homepage = "https://cmake.org/",
    recipe_maintainers = { "tale" },
    default_license = "BSD-3-Clause",
    upstream = {
        github = "Kitware/CMake",
        repository_id = 537699,
        tag = "v{version}",
    },
    source = {
        url = "https://github.com/Kitware/CMake/releases/download/v{version}/cmake-{version}.tar.gz",
        archive = "tar.gz",
        strip_prefix = "cmake-{version}",
    },
    build = {
        backend = "custom",
        -- The debugger tests bind Unix sockets in the build directory.
        allow = { "local-network" },
        dependencies = {
            {
                package = "openssl",
                kind = "link_runtime",
            },
        },
        steps = {
            configure = {
                {
                    "/bin/sh",
                    "./bootstrap",
                    "--prefix={prefix}",
                    "--parallel={jobs}",
                    "--",
                    "-DCMAKE_BUILD_TYPE=Release",
                    "-DBUILD_TESTING=ON",
                    "-DBUILD_CursesDialog=OFF",
                    "-DOPENSSL_ROOT_DIR={dependencies.openssl}",
                },
            },
            build = {
                { "make", "-j{jobs}" },
            },
            check = {
                {
                    "./bin/ctest",
                    "--output-on-failure",
                    "--no-tests=error",
                    "--parallel",
                    "{jobs}",
                    "-R",
                    "^CMakeLib[.]",
                },
            },
            install = {
                { "make", "install" },
            },
        },
    },
    outputs = {
        bins = { "cmake", "ctest", "cpack" },
        checks = {
            { "cmake", "--version" },
            { "cmake", "-E", "capabilities" },
            { "cmake", "--system-information" },
            { "ctest", "--version" },
            { "cpack", "--version" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            default_version = "4.5.2",
        },
        ["aarch64-macos"] = {
            default_version = "4.5.2",
        },
        ["x86_64-linux"] = {
            default_version = "4.5.2",
        },
    },
    versions = {
        ["4.5.1"] = {
            digests = {
                ["aarch64-linux"] = "a79bf33cbe05686fdf79c2bbbcfe5e8e62ad16d3d540fa737cbedfeed41fb69e",
                ["aarch64-macos"] = "a79bf33cbe05686fdf79c2bbbcfe5e8e62ad16d3d540fa737cbedfeed41fb69e",
                ["x86_64-linux"] = "a79bf33cbe05686fdf79c2bbbcfe5e8e62ad16d3d540fa737cbedfeed41fb69e",
            },
        },
        ["4.5.2"] = {
            digests = {
                ["aarch64-linux"] = "643d30d1e939eaf827a9a8c4f1ec3ff67c2f6df9f8b90dc523f2c37eb545a2a7",
                ["aarch64-macos"] = "643d30d1e939eaf827a9a8c4f1ec3ff67c2f6df9f8b90dc523f2c37eb545a2a7",
                ["x86_64-linux"] = "643d30d1e939eaf827a9a8c4f1ec3ff67c2f6df9f8b90dc523f2c37eb545a2a7",
            },
        },
    },
}
