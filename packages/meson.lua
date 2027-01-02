return {
    name = "meson",
    description = "Build system that generates Ninja files",
    homepage = "https://mesonbuild.com",
    recipe_maintainers = { "tale" },
    default_license = "Apache-2.0",
    upstream = {
        github = "mesonbuild/meson",
        repository_id = 19784232,
        tag = "{version}",
    },
    prebuilt = {
        github = "mesonbuild/meson",
        tag = "{version}",
        asset = "meson-{version}.tar.gz",
        install = {
            Archive = {
                format = "TarGz",
                strip_prefix = "meson-{version}",
            },
        },
        dependencies = {
            { package = "python", kind = "runtime" },
        },
        steps = {
            install = {
                {
                    "rm",
                    "-rf",
                    "test cases",
                    "manual tests",
                    "unittests",
                    "cross",
                    "packaging",
                    "graphics",
                    "data",
                    "tools",
                    "meson.egg-info",
                    "setup.py",
                    "setup.cfg",
                    "MANIFEST.in",
                    "pyproject.toml",
                    "PKG-INFO",
                    "contributing.md",
                    "run_unittests.py",
                    "run_tests.py",
                    "run_project_tests.py",
                    "run_meson_command_tests.py",
                    "run_cross_test.py",
                },
                -- The source tree runs in place, so it lives under lib/meson and bin/meson
                -- runs it with the catalog's python.
                {
                    "sh",
                    "-c",
                    [[mkdir -p lib/meson bin && mv meson.py mesonbuild COPYING README.md man lib/meson/ && printf '#!/bin/sh\nexec "%s/bin/python3" "%s/lib/meson/meson.py" "$@"\n' "$1" "$2" > bin/meson && chmod 755 bin/meson]],
                    "sh",
                    "{dependencies.python}",
                    "{prefix}",
                },
            },
        },
    },
    outputs = {
        bins = { "meson" },
        checks = {
            { "meson", "--version" },
            { "meson", "--help" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            default_version = "1.13.1",
        },
        ["aarch64-macos"] = {
            default_version = "1.13.1",
        },
        ["x86_64-linux"] = {
            default_version = "1.13.1",
        },
    },
    versions = {
        ["1.13.0"] = {
            digests = {
                ["aarch64-linux"] = "9c689a80a73bd51d98868f463f3554a64e4def838a609c2bfd223f048b0c2d02",
                ["aarch64-macos"] = "9c689a80a73bd51d98868f463f3554a64e4def838a609c2bfd223f048b0c2d02",
                ["x86_64-linux"] = "9c689a80a73bd51d98868f463f3554a64e4def838a609c2bfd223f048b0c2d02",
            },
            trees = {
                ["aarch64-linux"] = "76535b91ddf64dd75c628221e24288678f3666a5e73d049624b5671792b6427a",
                ["aarch64-macos"] = "76535b91ddf64dd75c628221e24288678f3666a5e73d049624b5671792b6427a",
                ["x86_64-linux"] = "76535b91ddf64dd75c628221e24288678f3666a5e73d049624b5671792b6427a",
            },
        },
        ["1.13.1"] = {
            digests = {
                ["aarch64-linux"] = "5d9174368bcbd90902a8283311ac28f8d8a4aca7e0a01a8da4d547917add3cf2",
                ["aarch64-macos"] = "5d9174368bcbd90902a8283311ac28f8d8a4aca7e0a01a8da4d547917add3cf2",
                ["x86_64-linux"] = "5d9174368bcbd90902a8283311ac28f8d8a4aca7e0a01a8da4d547917add3cf2",
            },
            trees = {
                ["aarch64-linux"] = "5d4fdd5503fd59f080e5a5b0957416818f101226409b800c8f6ee9c6f3899c81",
                ["aarch64-macos"] = "5d4fdd5503fd59f080e5a5b0957416818f101226409b800c8f6ee9c6f3899c81",
                ["x86_64-linux"] = "5d4fdd5503fd59f080e5a5b0957416818f101226409b800c8f6ee9c6f3899c81",
            },
        },
    },
}
