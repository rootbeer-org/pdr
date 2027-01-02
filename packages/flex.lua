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
            default_version = "2.7.32",
        },
        ["aarch64-macos"] = {
            default_version = "2.7.32",
        },
        ["x86_64-linux"] = {
            default_version = "2.7.32",
        },
    },
    versions = {
        ["2.7.31"] = {
            digests = {
                ["aarch64-linux"] = "ace70dc21e7a2d7632208f56a80520a578ed7fc174d3215d8cf611027261cb89",
                ["aarch64-macos"] = "ace70dc21e7a2d7632208f56a80520a578ed7fc174d3215d8cf611027261cb89",
                ["x86_64-linux"] = "ace70dc21e7a2d7632208f56a80520a578ed7fc174d3215d8cf611027261cb89",
            },
        },
        ["2.7.32"] = {
            digests = {
                ["aarch64-linux"] = "b71e9632ff5735c51a3a30a983237a51fce57b69fee6571157d8a7dc3b5467e7",
                ["aarch64-macos"] = "b71e9632ff5735c51a3a30a983237a51fce57b69fee6571157d8a7dc3b5467e7",
                ["x86_64-linux"] = "b71e9632ff5735c51a3a30a983237a51fce57b69fee6571157d8a7dc3b5467e7",
            },
        },
    },
}
