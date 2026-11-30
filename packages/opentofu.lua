return {
    name = "opentofu",
    description = "Provision infrastructure from configuration files",
    homepage = "https://opentofu.org",
    recipe_maintainers = { "tale" },
    default_license = "MPL-2.0",
    upstream = {
        github = "opentofu/opentofu",
        repository_id = 679421146,
        tag = "v{version}",
    },
    source = {
        url = "https://codeload.github.com/opentofu/opentofu/tar.gz/refs/tags/{tag}",
        archive = "tar.gz",
        strip_prefix = "opentofu-{version}",
    },
    build = {
        backend = "go",
        go = {
            binaries = {
                tofu = "./cmd/tofu",
            },
            variables = {
                -- Without this the binary reports itself as a -dev prerelease.
                ["github.com/opentofu/opentofu/version.dev"] = "no",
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
        bins = { "tofu" },
        checks = {
            {
                "sh",
                "-c",
                "tofu version | head -n 1 | grep -qx 'OpenTofu v[0-9.]*' && printf '%s\\n' ok",
            },
            {
                "sh",
                "-c",
                [[set -e
printf 'variable "x" {default=1}\n' | tofu fmt - | grep -q 'default = 1'
printf '%s\n' ok]],
            },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            default_version = "1.13.11",
        },
        ["aarch64-macos"] = {
            default_version = "1.13.11",
        },
        ["x86_64-linux"] = {
            default_version = "1.13.11",
        },
    },
    versions = {
        ["1.13.10"] = {
            digests = {
                ["aarch64-linux"] = "2442f6bf9c18810cf3923dcbf7070a0023d2af8203661c24d857f0d156837dd9",
                ["aarch64-macos"] = "2442f6bf9c18810cf3923dcbf7070a0023d2af8203661c24d857f0d156837dd9",
                ["x86_64-linux"] = "2442f6bf9c18810cf3923dcbf7070a0023d2af8203661c24d857f0d156837dd9",
            },
        },
        ["1.13.11"] = {
            digests = {
                ["aarch64-linux"] = "339a47d8f961b4ee4c9ff6c0b3371679419646fa8ecfebdbe4177ff994ba5bc1",
                ["aarch64-macos"] = "339a47d8f961b4ee4c9ff6c0b3371679419646fa8ecfebdbe4177ff994ba5bc1",
                ["x86_64-linux"] = "339a47d8f961b4ee4c9ff6c0b3371679419646fa8ecfebdbe4177ff994ba5bc1",
            },
        },
    },
}
