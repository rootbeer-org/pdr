return {
    name = "go",
    description = "Go compiler and toolchain",
    homepage = "https://go.dev",
    recipe_maintainers = { "tale" },
    default_license = "BSD-3-Clause",
    upstream = {
        git = "https://go.googlesource.com/go",
        tag = "go{version}",
    },
    prebuilt = {
        url = "https://go.dev/dl/go{version}.{target}.tar.gz",
        install = {
            Archive = {
                format = "TarGz",
                strip_prefix = "go",
            },
        },
        steps = {
            install = {
                {
                    "sh",
                    "-c",
                    "rm -rf lib/time/update.bash src/*.bash src/*.rc src/cmd/vendor/golang.org/x/sys/windows/*.bash src/cmd/vendor/golang.org/x/tools/internal/diff/lcs/git.sh src/crypto/internal/boring/*.sh src/debug/elf/testdata/libtiffxx.so_ src/go/doc/comment/mkstd.sh src/regexp/syntax/make_perl_groups.pl src/runtime/race/mkcgo.sh src/simd/archsimd/_gen/simdgen/etetest.sh",
                },
            },
        },
    },
    outputs = {
        bins = {
            go = "bin/go",
            gofmt = "bin/gofmt",
        },
        checks = {
            { "go", "version" },
        },
    },
    platforms = {
        ["aarch64-linux"] = {
            target = "linux-arm64",
            default_version = "1.27.5",
        },
        ["aarch64-macos"] = {
            target = "darwin-arm64",
            default_version = "1.27.5",
        },
        ["x86_64-linux"] = {
            target = "linux-amd64",
            default_version = "1.27.5",
        },
    },
    versions = {
        ["1.27.4"] = {
            digests = {
                ["aarch64-linux"] = "3392582988a273a87ab5043ee1b2c9c17a2c3c00580bf9326c47a2e0aaaeac92",
                ["aarch64-macos"] = "91a44a2b8a716600ad94a4f143e156116620db8828086a6e3602291be9bd0bb4",
                ["x86_64-linux"] = "7226736c2339719cda28fbf3a54d71aa63bcefe376e98cef00034268dab24840",
            },
        },
        ["1.27.5"] = {
            digests = {
                ["aarch64-linux"] = "6646f0fca41f88090aef3ebbfc2b93a80b33c329f16f8a140302809eea0ebbdb",
                ["aarch64-macos"] = "fc3e42ad253316ca380b8c79650e5949a2070035240bcba14020400eef19d2b0",
                ["x86_64-linux"] = "174b28eaedab04ef98bf14ee72d24122d14f66fcde618c76028b61d9f88fff91",
            },
            trees = {
                ["aarch64-linux"] = "1fa27ca7e6ad0d6b6a0f0ecc22e6d3e4fa15309e31dd315e0f7aa73e938a3d9d",
                ["aarch64-macos"] = "386035f325fb8ca15437ae5fcbe5a4947437c7ec67b3de20cb5529a2a072eddc",
                ["x86_64-linux"] = "898d4116e7e3c47c70dc36831f34ba074201d99e1d3c6aeccec8f01a3c89dbe3",
            },
        },
    },
}
