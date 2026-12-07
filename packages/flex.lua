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
            default_version = "2.7.17",
        },
        ["aarch64-macos"] = {
            default_version = "2.7.17",
        },
        ["x86_64-linux"] = {
            default_version = "2.7.17",
        },
    },
    versions = {
        ["2.7.16"] = {
            digests = {
                ["aarch64-linux"] = "ec52ad260f390102c834593e2a2de0d33e9acf3ce0434fb1c77c1bdaf0b1ad27",
                ["aarch64-macos"] = "ec52ad260f390102c834593e2a2de0d33e9acf3ce0434fb1c77c1bdaf0b1ad27",
                ["x86_64-linux"] = "ec52ad260f390102c834593e2a2de0d33e9acf3ce0434fb1c77c1bdaf0b1ad27",
            },
        },
        ["2.7.17"] = {
            digests = {
                ["aarch64-linux"] = "5b3d69694b28bbbe74563a3075fadfceae0c9f8ac2a092b1aaee5a70e067cdcd",
                ["aarch64-macos"] = "5b3d69694b28bbbe74563a3075fadfceae0c9f8ac2a092b1aaee5a70e067cdcd",
                ["x86_64-linux"] = "5b3d69694b28bbbe74563a3075fadfceae0c9f8ac2a092b1aaee5a70e067cdcd",
            },
        },
    },
}
