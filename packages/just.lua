return {
    name = "just",
    description = "Run project commands",
    homepage = "https://just.systems",
    recipe_maintainers = { "tale" },
    default_license = "CC0-1.0",
    upstream = {
        github = "casey/just",
        repository_id = 61349723,
        tag = "{version}",
    },
    prebuilt = {
        github = "casey/just",
        tag = "{version}",
        asset = "just-{tag}-{target}.tar.gz",
    },
    outputs = {
        bins = { "just" },
        checks = {
            { "just", "--version" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            target = "aarch64-unknown-linux-musl",
            default_version = "1.60.0",
        },
        ["aarch64-macos"] = {
            target = "aarch64-apple-darwin",
            default_version = "1.60.0",
        },
        ["x86_64-linux"] = {
            target = "x86_64-unknown-linux-musl",
            default_version = "1.60.0",
        },
    },
    versions = {
        ["1.59.0"] = {
            digests = {
                ["aarch64-linux"] = "23871b1702bfd550fb5f901778fd4290ecf2ee034a45a889fbe96d89b188086d",
                ["aarch64-macos"] = "6574cea774ed4cae12e24b6aa11857de33e80dab4667cf628fd5840df96a2a9d",
                ["x86_64-linux"] = "409044617b6f06517c1035e55ca38c8c856ff8b650e41bc2aa1ef82d5903a23e",
            },
        },
        ["1.60.0"] = {
            digests = {
                ["aarch64-linux"] = "0f87f3faa0b6de4316e75e599543d9011476299702015191ad085870466125ca",
                ["aarch64-macos"] = "e106705404a9d8a6309378437503bc32d5e81c60afb194996ea8079f0936debd",
                ["x86_64-linux"] = "c8f0c3c43a4ad4061857a491dce23427f2828f24cff2ebb6dd8d8024ba79a131",
            },
            trees = {
                ["aarch64-linux"] = "ae6da34a8c3da6fe20bd1a70997cb2c3baf40c641be117a31ad807c7bd577b9a",
                ["aarch64-macos"] = "5bff53ae213a1459ea374b2ca34ed280b9424c29df91fd0bf3bf998d2a13956e",
                ["x86_64-linux"] = "026b9604871a1682117cc4670de84deafcb6abfd7d04c78c3415d61c66f58dbd",
            },
        },
    },
}
