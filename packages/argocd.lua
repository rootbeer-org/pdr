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
            default_version = "3.6.7",
        },
        ["aarch64-macos"] = {
            target = "darwin-arm64",
            default_version = "3.6.7",
        },
        ["x86_64-linux"] = {
            target = "linux-amd64",
            default_version = "3.6.7",
        },
    },
    versions = {
        ["3.6.6"] = {
            digests = {
                ["aarch64-linux"] = "00f13d0d5d84b8c9652613573027a19f9034dc6a8fc98c8113df3d4919de7027",
                ["aarch64-macos"] = "b13b5c39a353e522c5d4390cbba6808b4b383c3043b411d7143fe100a2840817",
                ["x86_64-linux"] = "7d501846c7fadf6e2cd3d077fb522f5464f9000b795c0530a154ed080dba8a51",
            },
        },
        ["3.6.7"] = {
            digests = {
                ["aarch64-linux"] = "073bd0bb7efd6c3d095aeed40b251e59146cec8cb29b75131a343c9679864bc4",
                ["aarch64-macos"] = "168a58e90048f265b832d404e6fc892067279c8d7f163a8b28c6840bf3571404",
                ["x86_64-linux"] = "ba0626c66c1edb9f2e0b19ed3bae641c9994c915abb586e3ff226a58bd19034b",
            },
        },
    },
}
