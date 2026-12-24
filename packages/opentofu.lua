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
            default_version = "1.13.13",
        },
        ["aarch64-macos"] = {
            default_version = "1.13.13",
        },
        ["x86_64-linux"] = {
            default_version = "1.13.13",
        },
    },
    versions = {
        ["1.13.12"] = {
            digests = {
                ["aarch64-linux"] = "f50b8eeb3b017477484ca6de1b628a0a031dac70a0b7ce585cde81c480ce2b3c",
                ["aarch64-macos"] = "f50b8eeb3b017477484ca6de1b628a0a031dac70a0b7ce585cde81c480ce2b3c",
                ["x86_64-linux"] = "f50b8eeb3b017477484ca6de1b628a0a031dac70a0b7ce585cde81c480ce2b3c",
            },
        },
        ["1.13.13"] = {
            digests = {
                ["aarch64-linux"] = "a2c28128e38dabc5f0bf9c3de4ae02128cc9cf9be47b041ecfcc77b1d48e35b7",
                ["aarch64-macos"] = "a2c28128e38dabc5f0bf9c3de4ae02128cc9cf9be47b041ecfcc77b1d48e35b7",
                ["x86_64-linux"] = "a2c28128e38dabc5f0bf9c3de4ae02128cc9cf9be47b041ecfcc77b1d48e35b7",
            },
        },
    },
}
