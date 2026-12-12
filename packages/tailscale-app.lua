return {
    name = "tailscale-app",
    description = "Connect devices on a private WireGuard network from the menu bar",
    homepage = "https://tailscale.com/",
    recipe_maintainers = { "tale" },
    default_license = "LicenseRef-Proprietary",
    upstream = {
        github = "tailscale/tailscale",
        repository_id = 237523442,
        tag = "v{version}",
    },
    prebuilt = {
        url = "https://pkgs.tailscale.com/stable/Tailscale-{version}-macos.pkg",
        mirror = true,
        steps = {
            install = {
                -- The CLI finds its bundle from the path it runs as, so a link
                -- into the app fails and this wrapper runs it by its real path.
                {
                    "/bin/sh",
                    "-c",
                    [[mkdir bin && printf '#!/bin/sh\nexec "%s/Tailscale.app/Contents/MacOS/Tailscale" "$@"\n' "$1" > bin/tailscale && chmod 755 bin/tailscale]],
                    "sh",
                    "{prefix}",
                },
            },
        },
    },
    outputs = {
        bins = { "tailscale" },
        apps = {
            -- Its network extension only loads from /Applications.
            ["Tailscale.app"] = { path = "Tailscale.app", updates = "self", location = "system" },
        },
        -- The wrapper's interpreter.
        host = { "/bin/sh" },
        checks = {
            { "tailscale", "version" },
        },
    },
    platforms = {
        ["aarch64-macos"] = {
            default_version = "1.106.5",
        },
    },
    versions = {
        ["1.104.7"] = {
            digests = {
                ["aarch64-macos"] = "0ecab60e098d31f9cbd334867474293dc08978154665da75c3f3fe1f8215d6e7",
            },
            trees = {
                ["aarch64-macos"] = "2392c0a5db4cace77a0855c94db28d1de3ed0d95e97fc107bca5eae6cb04bcb3",
            },
        },
        ["1.106.5"] = {
            digests = {
                ["aarch64-macos"] = "69f0bc28f15215b8b48b8406683c690980624ef04e7dd665c150d2cd8bd7d5ba",
            },
            trees = {
                ["aarch64-macos"] = "4c29c9985b861e9fcd4a5a1b8d2a35c48e325efdbb3c7b9358b21a1c17934962",
            },
        },
    },
}
