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
            default_version = "2.7.24",
        },
        ["aarch64-macos"] = {
            default_version = "2.7.24",
        },
        ["x86_64-linux"] = {
            default_version = "2.7.24",
        },
    },
    versions = {
        ["2.7.23"] = {
            digests = {
                ["aarch64-linux"] = "e1d2d21df1d25b3f4a3f3fc0e4af728b22f829161a906369c9495c5673330130",
                ["aarch64-macos"] = "e1d2d21df1d25b3f4a3f3fc0e4af728b22f829161a906369c9495c5673330130",
                ["x86_64-linux"] = "e1d2d21df1d25b3f4a3f3fc0e4af728b22f829161a906369c9495c5673330130",
            },
        },
        ["2.7.24"] = {
            digests = {
                ["aarch64-linux"] = "d680ebfea5d955693cc0a61076962cac547403d79c041208677c4a98ffee749b",
                ["aarch64-macos"] = "d680ebfea5d955693cc0a61076962cac547403d79c041208677c4a98ffee749b",
                ["x86_64-linux"] = "d680ebfea5d955693cc0a61076962cac547403d79c041208677c4a98ffee749b",
            },
        },
    },
}
