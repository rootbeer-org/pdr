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
            default_version = "2026.12.20",
        },
        ["aarch64-macos"] = {
            target = "macos-arm64",
            default_version = "2026.12.20",
        },
        ["x86_64-linux"] = {
            target = "linux-x64-musl",
            default_version = "2026.12.20",
        },
    },
    versions = {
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
        ["2026.12.20"] = {
            digests = {
                ["aarch64-linux"] = "a43a4e69cda13177885023bc9762b64ce47ecbeea66b96d3f8d1142c3d1f5f24",
                ["aarch64-macos"] = "5acb1f105fadf7ac29fd6f7fa221db5fd36c0e4e891d09f90b73442ecf37006b",
                ["x86_64-linux"] = "9c9638526c9fdaab0391c2b0deb10d53fde194ef2187d34b052b83b015de7770",
            },
            trees = {
                ["aarch64-linux"] = "bda520699999954b76a38e1c648dcc3e397baadd6791cda357c3d8a684f3e727",
                ["aarch64-macos"] = "483cb04b2dd8b44d1178aa23fa3343876a26a59af8013564e9306dc9422489cc",
                ["x86_64-linux"] = "a5e45276ef1b8dfe193033e33e5315250969157d9baac8a6c19c476590555c25",
            },
        },
    },
}
