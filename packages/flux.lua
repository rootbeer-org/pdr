return {
    name = "flux",
    aliases = { "fluxcd" },
    description = "Manage Kubernetes deployments with GitOps",
    homepage = "https://fluxcd.io/",
    recipe_maintainers = { "tale" },
    default_license = "Apache-2.0",
    upstream = {
        github = "fluxcd/flux2",
        repository_id = 258469100,
        tag = "v{version}",
    },
    prebuilt = {
        github = "fluxcd/flux2",
        tag = "v{version}",
        asset = "flux_{version}_{target}.tar.gz",
    },
    outputs = {
        bins = { "flux" },
        checks = {
            { "flux", "version", "--client" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            target = "linux_arm64",
            default_version = "2.10.2",
        },
        ["aarch64-macos"] = {
            target = "darwin_arm64",
            default_version = "2.10.2",
        },
        ["x86_64-linux"] = {
            target = "linux_amd64",
            default_version = "2.10.2",
        },
    },
    versions = {
        ["2.10.1"] = {
            digests = {
                ["aarch64-linux"] = "da18ddb25c9614405d9e2f13ad014fd660bfcbe7218674cabf9325db73f811e2",
                ["aarch64-macos"] = "c0a8dc285c568905ae38e25074985f3181c82a3c8d66316959561f27a626909d",
                ["x86_64-linux"] = "967365ff84aabc97871827ff33713ef0c09f62dd83c18759e3a5e39adcea9285",
            },
        },
        ["2.10.2"] = {
            digests = {
                ["aarch64-linux"] = "08465ab8689552fa14cf595e83ce643f2a8576eb8b01251d7d7e5604302a82c6",
                ["aarch64-macos"] = "2528aa7412f54b4db95526ced887439d4900487b65ffecd772d08d6cf9016ca1",
                ["x86_64-linux"] = "bb8d4e122bbd22224ecbbd519e0ef65d74e2468410f4293ad56926d1db769544",
            },
            trees = {
                ["aarch64-linux"] = "7a3b900d39df9b9e0dd77a51c4285cf79ced1d3f067d40e9f1f342096d5057d8",
                ["aarch64-macos"] = "7c105215347131e0d46b3137bc7ce2477230614c511bf98ba97cbbf7bfdac4a1",
                ["x86_64-linux"] = "43ec1b698730aabb3dfad937e5d5cd52ce947f4dae2782d98e50b8ec6b665b2e",
            },
        },
    },
}
