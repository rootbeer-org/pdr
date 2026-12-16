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
            default_version = "2.7.22",
        },
        ["aarch64-macos"] = {
            default_version = "2.7.22",
        },
        ["x86_64-linux"] = {
            default_version = "2.7.22",
        },
    },
    versions = {
        ["2.7.21"] = {
            digests = {
                ["aarch64-linux"] = "f85b538f997f50e3f391b87d051021aad41c4335b61a43bf82e82659044bb361",
                ["aarch64-macos"] = "f85b538f997f50e3f391b87d051021aad41c4335b61a43bf82e82659044bb361",
                ["x86_64-linux"] = "f85b538f997f50e3f391b87d051021aad41c4335b61a43bf82e82659044bb361",
            },
        },
        ["2.7.22"] = {
            digests = {
                ["aarch64-linux"] = "b19f05199695ae7459f0fbf64b9b0af157c76131d45e1dba00aaf9cf08392fcb",
                ["aarch64-macos"] = "b19f05199695ae7459f0fbf64b9b0af157c76131d45e1dba00aaf9cf08392fcb",
                ["x86_64-linux"] = "b19f05199695ae7459f0fbf64b9b0af157c76131d45e1dba00aaf9cf08392fcb",
            },
        },
    },
}
