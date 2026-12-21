return {
    name = "erlang",
    description = "Erlang/OTP runtime, compiler, and tools",
    homepage = "https://www.erlang.org/",
    recipe_maintainers = { "tale" },
    default_license = "Apache-2.0",
    upstream = {
        github = "erlang/otp",
        repository_id = 374927,
        tag = "OTP-{version}",
        lines = { by = "major", keep = 2 },
    },
    source = {
        url = "https://github.com/erlang/otp/releases/download/{tag}/otp_src_{version}.tar.gz",
        archive = "tar.gz",
        strip_prefix = "otp_src_{version}",
    },
    build = {
        backend = "custom",
        dependencies = {
            {
                package = "openssl",
                kind = "link_runtime",
            },
            {
                package = "ncurses",
                kind = "link_runtime",
            },
        },
        steps = {
            configure = {
                {
                    "sh",
                    "-c",
                    -- Linux only: without it OTP adds the host openssl directories to the crypto NIF runpath.
                    'case $(uname -s) in Linux) set -- "$@" --with-ssl-rpath={dependencies.openssl}/lib ;; esac; exec ./configure "$@"',
                    "sh",
                    "--prefix={prefix}",
                    "--with-ssl={dependencies.openssl}",
                    "--without-wx",
                    "--without-odbc",
                    "--without-javac",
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
        bins = { "erl", "erlc", "escript", "dialyzer", "epmd", "ct_run", "typer" },
        checks = {
            { "erl", "-noshell", "-eval", 'io:format("~p~n",[1+1]), halt().' },
            {
                "erl",
                "-noshell",
                "-eval",
                'crypto:start(), io:format("~p~n",[crypto:hash(sha256,<<"a">>) =/= <<>>]), halt().',
            },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            default_version = "29.2.1",
        },
        ["aarch64-macos"] = {
            default_version = "29.2.1",
        },
        ["x86_64-linux"] = {
            default_version = "29.2.1",
        },
    },
    versions = {
        ["28.5.0.11"] = {
            digests = {
                ["aarch64-linux"] = "8a16d1cc815be6c3ae327cfafb56bc84b309334867df2cf477e6778dd215d717",
                ["aarch64-macos"] = "8a16d1cc815be6c3ae327cfafb56bc84b309334867df2cf477e6778dd215d717",
                ["x86_64-linux"] = "8a16d1cc815be6c3ae327cfafb56bc84b309334867df2cf477e6778dd215d717",
            },
        },
        ["29.2.1"] = {
            digests = {
                ["aarch64-linux"] = "f0e009b4279f0ec8c1071b470e83203ffe510ba48ac978f1f5ab394552b72491",
                ["aarch64-macos"] = "f0e009b4279f0ec8c1071b470e83203ffe510ba48ac978f1f5ab394552b72491",
                ["x86_64-linux"] = "f0e009b4279f0ec8c1071b470e83203ffe510ba48ac978f1f5ab394552b72491",
            },
        },
    },
}
