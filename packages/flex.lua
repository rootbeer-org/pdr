return {
    name = "flex",
    description = "Fast lexical analyzer generator",
    homepage = "https://github.com/westes/flex",
    recipe_maintainers = { "tale" },
    default_license = "BSD-2-Clause",
    upstream = {
        github = "westes/flex",
        repository_id = 14521001,
        tag = "v{version}",
    },
    source = {
        url = "https://github.com/westes/flex/releases/download/{tag}/flex-{version}.tar.gz",
        archive = "tar.gz",
        strip_prefix = "flex-{version}",
    },
    build = {
        backend = "custom",
        dependencies = {
            {
                package = "m4",
                kind = "build",
            },
            {
                -- Flex runs m4 when it generates scanners, so the installed flex must find it by path.
                package = "m4",
                kind = "runtime",
            },
        },
        libraries = { "lib/libfl.a", "lib/libfl.{shared_extension}" },
        steps = {
            configure = {
                {
                    "sh",
                    "./configure",
                    "--prefix={prefix}",
                    "--disable-nls",
                    "M4={dependencies.m4}/bin/m4",
                },
            },
            build = {
                { "make", "-j{jobs}" },
            },
            install = {
                { "make", "install" },
            },
        },
    },
    outputs = {
        bins = { "flex", "flex++", "lex" },
        checks = {
            { "flex", "--version" },
            {
                "sh",
                "-c",
                [[set -e
d=$(mktemp -d "$TMPDIR/flex-check.XXXXXX")
cd "$d"
printf '%%%%\nhello  printf("rootbeer\\n");\n%%%%\nint main(void) { return yylex(); }\n' > check.l
flex check.l
test -s lex.yy.c]],
            },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            default_version = "2.7.27",
        },
        ["aarch64-macos"] = {
            default_version = "2.7.27",
        },
        ["x86_64-linux"] = {
            default_version = "2.7.27",
        },
    },
    versions = {
        ["2.7.26"] = {
            digests = {
                ["aarch64-linux"] = "418b74589bac73cfedf49730422a8ec6bc20f68ff564e9e65aa9a8873f18f0bc",
                ["aarch64-macos"] = "418b74589bac73cfedf49730422a8ec6bc20f68ff564e9e65aa9a8873f18f0bc",
                ["x86_64-linux"] = "418b74589bac73cfedf49730422a8ec6bc20f68ff564e9e65aa9a8873f18f0bc",
            },
        },
        ["2.7.27"] = {
            digests = {
                ["aarch64-linux"] = "f879034ee6878327c88efd6f61a715437113d5a6e072644a652f5461e13a97b3",
                ["aarch64-macos"] = "f879034ee6878327c88efd6f61a715437113d5a6e072644a652f5461e13a97b3",
                ["x86_64-linux"] = "f879034ee6878327c88efd6f61a715437113d5a6e072644a652f5461e13a97b3",
            },
        },
    },
}
