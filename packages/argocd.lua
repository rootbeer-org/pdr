return {
    name = "argocd",
    description = "Manage Argo CD applications and deployments",
    homepage = "https://argo-cd.readthedocs.io",
    recipe_maintainers = { "tale" },
    default_license = "Apache-2.0",
    upstream = {
        github = "argoproj/argo-cd",
        repository_id = 120896210,
        tag = "v{version}",
    },
    prebuilt = {
        github = "argoproj/argo-cd",
        tag = "v{version}",
        asset = "argocd-{target}",
    },
    outputs = {
        bins = { "argocd" },
        checks = {
            { "argocd", "version", "--client", "--short" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            target = "linux-arm64",
            default_version = "3.6.4",
        },
        ["aarch64-macos"] = {
            target = "darwin-arm64",
            default_version = "3.6.4",
        },
        ["x86_64-linux"] = {
            target = "linux-amd64",
            default_version = "3.6.4",
        },
    },
    versions = {
        ["3.6.3"] = {
            digests = {
                ["aarch64-linux"] = "04a7b681d6c5eec193159705c5556114f8cba98abada4c17c3991124065e1964",
                ["aarch64-macos"] = "1b45f9805b54375d7b0d18fb646b64dca153b98527443716e07b0aced45ce623",
                ["x86_64-linux"] = "3750cd7ed2a2ef05c640344b86f29aa99c9783e847c8f326c81e3900ad39412b",
            },
        },
        ["3.6.4"] = {
            digests = {
                ["aarch64-linux"] = "805dc42b103d5cd5d065d7740d106c04a0bc1f29b14b3413236068a6107ee7fb",
                ["aarch64-macos"] = "775f85e403a5081f1b78d4e46970d40e61a5566255aba201634a1ad86ce921e0",
                ["x86_64-linux"] = "918edd91b3e2d5444fc0c682336707cf3fd9eca73bb80a95b890a46494ebef7c",
            },
        },
    },
}
