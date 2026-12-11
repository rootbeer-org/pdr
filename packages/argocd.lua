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
            default_version = "3.6.6",
        },
        ["aarch64-macos"] = {
            target = "darwin-arm64",
            default_version = "3.6.6",
        },
        ["x86_64-linux"] = {
            target = "linux-amd64",
            default_version = "3.6.6",
        },
    },
    versions = {
        ["3.6.4"] = {
            digests = {
                ["aarch64-linux"] = "805dc42b103d5cd5d065d7740d106c04a0bc1f29b14b3413236068a6107ee7fb",
                ["aarch64-macos"] = "775f85e403a5081f1b78d4e46970d40e61a5566255aba201634a1ad86ce921e0",
                ["x86_64-linux"] = "918edd91b3e2d5444fc0c682336707cf3fd9eca73bb80a95b890a46494ebef7c",
            },
        },
        ["3.6.6"] = {
            digests = {
                ["aarch64-linux"] = "00f13d0d5d84b8c9652613573027a19f9034dc6a8fc98c8113df3d4919de7027",
                ["aarch64-macos"] = "b13b5c39a353e522c5d4390cbba6808b4b383c3043b411d7143fe100a2840817",
                ["x86_64-linux"] = "7d501846c7fadf6e2cd3d077fb522f5464f9000b795c0530a154ed080dba8a51",
            },
        },
    },
}
