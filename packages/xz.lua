return {
    name = "xz",
    aliases = { "xz-utils" },
    description = "Compress and decompress XZ streams",
    homepage = "https://tukaani.org/xz/",
    recipe_maintainers = { "tale" },
    default_license = "0BSD",
    upstream = {
        github = "tukaani-project/xz",
        repository_id = 553665726,
        tag = "v{version}",
    },
    source = {
        url = "https://github.com/tukaani-project/xz/releases/download/v{version}/xz-{version}.tar.gz",
        archive = "tar.gz",
        strip_prefix = "xz-{version}",
    },
    build = {
        backend = "autotools",
        configure = {
            "--disable-shared",
            "--enable-static",
            "--disable-nls",
            "--disable-scripts",
            "--disable-doc",
        },
        libraries = { "lib/liblzma.a" },
    },
    outputs = {
        bins = { "xz", "xzdec", "lzmadec", "lzmainfo" },
        checks = {
            { "xz", "--version" },
            { "xzdec", "--version" },
            { "lzmadec", "--version" },
            { "lzmainfo", "--version" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            default_version = "5.8.5",
        },
        ["aarch64-macos"] = {
            default_version = "5.8.5",
        },
        ["x86_64-linux"] = {
            default_version = "5.8.5",
        },
    },
    versions = {
        ["5.8.4"] = {
            digests = {
                ["aarch64-linux"] = "0014c7886930454fe8bd4228665b51af55eeae560ea135c9c4cd33f55b2591d9",
                ["aarch64-macos"] = "0014c7886930454fe8bd4228665b51af55eeae560ea135c9c4cd33f55b2591d9",
                ["x86_64-linux"] = "0014c7886930454fe8bd4228665b51af55eeae560ea135c9c4cd33f55b2591d9",
            },
        },
        ["5.8.5"] = {
            digests = {
                ["aarch64-linux"] = "7393bd41ebac79c9817547f27b599a55db5574978f5902453f5a9e6665fec789",
                ["aarch64-macos"] = "7393bd41ebac79c9817547f27b599a55db5574978f5902453f5a9e6665fec789",
                ["x86_64-linux"] = "7393bd41ebac79c9817547f27b599a55db5574978f5902453f5a9e6665fec789",
            },
        },
    },
}
