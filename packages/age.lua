return {
    name = "age",
    description = "Encrypt files with small explicit keys",
    homepage = "https://age-encryption.org/",
    recipe_maintainers = { "tale" },
    default_license = "BSD-3-Clause",
    upstream = {
        github = "FiloSottile/age",
        repository_id = 187403699,
        tag = "v{version}",
    },
    source = {
        url = "https://codeload.github.com/FiloSottile/age/tar.gz/refs/tags/{tag}",
        archive = "tar.gz",
        strip_prefix = "age-{version}",
    },
    build = {
        backend = "go",
        go = {
            binaries = {
                age = "./cmd/age",
                ["age-keygen"] = "./cmd/age-keygen",
            },
            variables = {
                ["main.Version"] = "v{version}",
            },
        },
        dependencies = {
            {
                package = "go",
                kind = "build",
            },
        },
    },
    outputs = {
        bins = { "age", "age-keygen" },
        checks = {
            { "age", "--version" },
            { "age-keygen", "--version" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            default_version = "1.4.0",
        },
        ["aarch64-macos"] = {
            default_version = "1.4.0",
        },
        ["x86_64-linux"] = {
            default_version = "1.4.0",
        },
    },
    versions = {
        ["1.3.2"] = {
            digests = {
                ["aarch64-linux"] = "b07c28c6c4bdafa272073a310b75bc22c49da8904585a89c30e5ca4233e63843",
                ["aarch64-macos"] = "b07c28c6c4bdafa272073a310b75bc22c49da8904585a89c30e5ca4233e63843",
                ["x86_64-linux"] = "b07c28c6c4bdafa272073a310b75bc22c49da8904585a89c30e5ca4233e63843",
            },
            revision = 4,
        },
        ["1.4.0"] = {
            digests = {
                ["aarch64-linux"] = "9f0d15f26b5cc6c8f5770ba7442c3d42196eb8a10f9ac136c8dae06408a74a72",
                ["aarch64-macos"] = "9f0d15f26b5cc6c8f5770ba7442c3d42196eb8a10f9ac136c8dae06408a74a72",
                ["x86_64-linux"] = "9f0d15f26b5cc6c8f5770ba7442c3d42196eb8a10f9ac136c8dae06408a74a72",
            },
        },
    },
}
