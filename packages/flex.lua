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
            default_version = "2.7.13",
        },
        ["aarch64-macos"] = {
            default_version = "2.7.13",
        },
        ["x86_64-linux"] = {
            default_version = "2.7.13",
        },
    },
    versions = {
        ["2.7.12"] = {
            digests = {
                ["aarch64-linux"] = "4a9de7f658d6e6c07cc6d309a6bb99395db0d1980a03ff05255126c070142c99",
                ["aarch64-macos"] = "4a9de7f658d6e6c07cc6d309a6bb99395db0d1980a03ff05255126c070142c99",
                ["x86_64-linux"] = "4a9de7f658d6e6c07cc6d309a6bb99395db0d1980a03ff05255126c070142c99",
            },
        },
        ["2.7.13"] = {
            digests = {
                ["aarch64-linux"] = "f4bf0b01ab663e38051c66b84418138ed6b8b1f84262d655703f710cc0bfa549",
                ["aarch64-macos"] = "f4bf0b01ab663e38051c66b84418138ed6b8b1f84262d655703f710cc0bfa549",
                ["x86_64-linux"] = "f4bf0b01ab663e38051c66b84418138ed6b8b1f84262d655703f710cc0bfa549",
            },
        },
    },
}
