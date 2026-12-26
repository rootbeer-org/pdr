return {
    name = "mise",
    description = "Manage development tools and tasks",
    homepage = "https://mise.jdx.dev",
    recipe_maintainers = { "tale" },
    default_license = "MIT",
    upstream = {
        github = "jdx/mise",
        repository_id = 586920414,
        tag = "v{version}",
    },
    prebuilt = {
        github = "jdx/mise",
        tag = "v{version}",
        asset = "mise-{tag}-{target}.tar.gz",
    },
    outputs = {
        bins = { "mise" },
        checks = {
            { "mise", "--version" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            target = "linux-arm64-musl",
            default_version = "2026.12.19",
        },
        ["aarch64-macos"] = {
            target = "macos-arm64",
            default_version = "2026.12.19",
        },
        ["x86_64-linux"] = {
            target = "linux-x64-musl",
            default_version = "2026.12.19",
        },
    },
    versions = {
        ["2026.12.18"] = {
            digests = {
                ["aarch64-linux"] = "1e267ea95f1f0e93cf4f6680ab571056137983e46086ad7ead94c2e4fa191c15",
                ["aarch64-macos"] = "f150c7a0dd4ae3fe45515fc341afba7bd783990e71a72323e80db7bd8e481e33",
                ["x86_64-linux"] = "fb85ca19c97b380c478f422ae12cdcfa2d3e9eab474f77d680f1fb45969a8ce2",
            },
            trees = {
                ["aarch64-linux"] = "fd81b1a0d13b941dabcc76accdaca0a7e442aac7acbee22b9189acaf7cbf4a89",
                ["aarch64-macos"] = "e3737f1d0ac44b3aa84e074916b92c39538fcb2918c700b3d5f9cd0f1c57a532",
                ["x86_64-linux"] = "db7ce2f4b129c0f88363b045cc6bc793606ac73d5fabc5c1f7604a0c8faac1bb",
            },
        },
        ["2026.12.19"] = {
            digests = {
                ["aarch64-linux"] = "55005f4d0a161979591b87fa192073dbff1abcffe86976d51ee71fba4480e87f",
                ["aarch64-macos"] = "ada2d1804276f4c4b7cd0cd289b54929f385ae2a2a55ac413ca79037da155bcd",
                ["x86_64-linux"] = "3b0aef88c3bee29454bb2dc050403955e575633ef217a77d2bd2e00b0accae0b",
            },
            trees = {
                ["aarch64-linux"] = "99f5f82834e070d5dfbd4e78a5be4ef10901321787b14a296771ff39473138b1",
                ["aarch64-macos"] = "85a749fbc6723a4c65387efcf55faae335158f563a83a60a999d85b5f840e61b",
                ["x86_64-linux"] = "56919e155340a34e76fd29b6ec096df70d51ea77b31b4880e841c3d60d286263",
            },
        },
    },
}
