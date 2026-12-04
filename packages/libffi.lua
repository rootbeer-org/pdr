return {
    name = "libffi",
    description = "Portable foreign function interface library",
    homepage = "https://sourceware.org/libffi/",
    recipe_maintainers = { "tale" },
    default_license = "MIT",
    upstream = {
        github = "libffi/libffi",
        repository_id = 321154,
        tag = "v{version}",
    },
    source = {
        url = "https://github.com/libffi/libffi/releases/download/v{version}/libffi-{version}.tar.gz",
        archive = "tar.gz",
        strip_prefix = "libffi-{version}",
    },
    build = {
        backend = "autotools",
        configure = {
            "--enable-static",
            "--enable-shared",
            "--disable-docs",
            "--disable-multi-os-directory",
        },
        libraries = { "lib/libffi.a", "lib/libffi.{shared_extension}" },
    },
    outputs = {},
    platforms = {
        ["aarch64-linux"] = {
            default_version = "3.8.3",
        },
        ["aarch64-macos"] = {
            default_version = "3.8.3",
        },
        ["x86_64-linux"] = {
            default_version = "3.8.3",
        },
    },
    versions = {
        ["3.8.2"] = {
            digests = {
                ["aarch64-linux"] = "a699fda2b090c4b46cb79cf60c4dacfce480eb05742c0de66acf3af174a47f92",
                ["aarch64-macos"] = "a699fda2b090c4b46cb79cf60c4dacfce480eb05742c0de66acf3af174a47f92",
                ["x86_64-linux"] = "a699fda2b090c4b46cb79cf60c4dacfce480eb05742c0de66acf3af174a47f92",
            },
        },
        ["3.8.3"] = {
            digests = {
                ["aarch64-linux"] = "ec4eced49619165c5a18a66b00a0a501250e74eb1b0e7b6547c8beabf95a98e2",
                ["aarch64-macos"] = "ec4eced49619165c5a18a66b00a0a501250e74eb1b0e7b6547c8beabf95a98e2",
                ["x86_64-linux"] = "ec4eced49619165c5a18a66b00a0a501250e74eb1b0e7b6547c8beabf95a98e2",
            },
        },
    },
}
