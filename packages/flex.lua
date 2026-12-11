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
            default_version = "2.7.19",
        },
        ["aarch64-macos"] = {
            default_version = "2.7.19",
        },
        ["x86_64-linux"] = {
            default_version = "2.7.19",
        },
    },
    versions = {
        ["2.7.18"] = {
            digests = {
                ["aarch64-linux"] = "c4c3c44ba8b8688b5004224a4667ba86a5a896b513ed67559bc63f474e58f261",
                ["aarch64-macos"] = "c4c3c44ba8b8688b5004224a4667ba86a5a896b513ed67559bc63f474e58f261",
                ["x86_64-linux"] = "c4c3c44ba8b8688b5004224a4667ba86a5a896b513ed67559bc63f474e58f261",
            },
        },
        ["2.7.19"] = {
            digests = {
                ["aarch64-linux"] = "ae52943671ebb4dc355a722729b84d78b2dfe1b5a791bac4db7ed864d31bb6a4",
                ["aarch64-macos"] = "ae52943671ebb4dc355a722729b84d78b2dfe1b5a791bac4db7ed864d31bb6a4",
                ["x86_64-linux"] = "ae52943671ebb4dc355a722729b84d78b2dfe1b5a791bac4db7ed864d31bb6a4",
            },
        },
    },
}
