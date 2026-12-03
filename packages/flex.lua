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
            default_version = "2.7.15",
        },
        ["aarch64-macos"] = {
            default_version = "2.7.15",
        },
        ["x86_64-linux"] = {
            default_version = "2.7.15",
        },
    },
    versions = {
        ["2.7.14"] = {
            digests = {
                ["aarch64-linux"] = "54dac3d7ae3852a0eb863e28beb14d7e9125b53c830dd4d60b1e5b42c62d9acc",
                ["aarch64-macos"] = "54dac3d7ae3852a0eb863e28beb14d7e9125b53c830dd4d60b1e5b42c62d9acc",
                ["x86_64-linux"] = "54dac3d7ae3852a0eb863e28beb14d7e9125b53c830dd4d60b1e5b42c62d9acc",
            },
        },
        ["2.7.15"] = {
            digests = {
                ["aarch64-linux"] = "662a46fe197e40ce32b88ee562f06e407237b6c45c3b8650008c3d0326be3aa3",
                ["aarch64-macos"] = "662a46fe197e40ce32b88ee562f06e407237b6c45c3b8650008c3d0326be3aa3",
                ["x86_64-linux"] = "662a46fe197e40ce32b88ee562f06e407237b6c45c3b8650008c3d0326be3aa3",
            },
        },
    },
}
