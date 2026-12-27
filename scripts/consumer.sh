#!/bin/sh
# Build the documented example outside this workspace with an empty package cache.
set -eu
repo=$(cd "$(dirname "$0")/.." && pwd)
blood=$(command -v "$2")
case "$blood" in /*) ;; *) blood=$PWD/$blood ;; esac
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
export BLOOD_PKG_CACHE="$work/packages"
mkdir "$work/consumer"
cd "$work/consumer"
cp "$repo/example/main.blood" main.blood
case "$1" in
    outside)
        rev=$(cd "$repo" && git rev-parse HEAD)
        cat >package.blood <<END
Package {
    name: "example"
    src: "."
    caps: [.Stdio]
    deps: [Dep { name: "vision", source: .Git { url: "file://$repo", rev: "$rev" } }]
}
END
        BLOOD_PKG_ALLOW_LOCAL=1 "$blood" pkg lock
        ;;
    installed)
        version=$(awk -F'"' '/^    version: / { print $2 }' "$repo/package.blood")
        test -n "$version"
        rev=$(cd "$repo" && git rev-parse "v$version^{commit}")
        line=$(grep '^blood pkg add ' "$repo/README.md")
        test "$line" = "blood pkg add github:rvben/vision.blood@v$version --name vision"
        printf 'Package {\n    name: "example"\n    src: "."\n    caps: [.Stdio]\n    deps: []\n}\n' >package.blood
        "$blood" pkg add "github:rvben/vision.blood@v$version" --name vision
        ;;
    *) exit 2 ;;
esac
grep -Fq "commit: \"$rev\"" package.lock || { echo "unexpected commit in package.lock" >&2; exit 1; }
"$blood" build example.main -o sample --dev
./sample >actual
diff -u "$repo/example/expected.txt" actual
cat actual
echo "Verified vision at $rev"
