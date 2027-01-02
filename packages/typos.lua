return {
    name = "typos",
    description = "Find and fix spelling mistakes in source code",
    homepage = "https://github.com/crate-ci/typos",
    recipe_maintainers = { "tale" },
    default_license = "MIT OR Apache-2.0",
    upstream = {
        github = "crate-ci/typos",
        repository_id = 181782286,
        tag = "v{version}",
    },
    source = {
        url = "https://codeload.github.com/crate-ci/typos/tar.gz/refs/tags/{tag}",
        archive = "tar.gz",
        strip_prefix = "typos-{version}",
    },
    build = {
        backend = "rust",
        dependencies = {
            { package = "rust", kind = "build" },
        },
        rust = {
            packages = { "typos-cli" },
        },
    },
    outputs = {
        bins = { "typos" },
        checks = {
            { "typos", "--version" },
            { "typos", "--help" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            default_version = "1.54.1",
        },
        ["aarch64-macos"] = {
            default_version = "1.54.1",
        },
        ["x86_64-linux"] = {
            default_version = "1.54.1",
        },
    },
    versions = {
        ["1.54.0"] = {
            digests = {
                ["aarch64-linux"] = "c0545235ac78ab94a74b5ac3fe41b0b75e0075d4859fd23d31837bd0e5935d0c",
                ["aarch64-macos"] = "c0545235ac78ab94a74b5ac3fe41b0b75e0075d4859fd23d31837bd0e5935d0c",
                ["x86_64-linux"] = "c0545235ac78ab94a74b5ac3fe41b0b75e0075d4859fd23d31837bd0e5935d0c",
            },
        },
        ["1.54.1"] = {
            digests = {
                ["aarch64-linux"] = "ed17d016ae6876954df126ce72005d6c248f9467360856c542fe2eeef5b2f5dd",
                ["aarch64-macos"] = "ed17d016ae6876954df126ce72005d6c248f9467360856c542fe2eeef5b2f5dd",
                ["x86_64-linux"] = "ed17d016ae6876954df126ce72005d6c248f9467360856c542fe2eeef5b2f5dd",
            },
        },
    },
}
