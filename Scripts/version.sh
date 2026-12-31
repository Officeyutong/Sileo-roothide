#!/bin/sh
# Print the MARKETING_VERSION of the main Sileo target, which is also the deb version.
set -e
cd "$(dirname "$0")/.."
version=$(awk '
	/MARKETING_VERSION = /    { v = $3; gsub(/[";]/, "", v) }
	/PRODUCT_NAME = Sileo;/   { print v }
' Sileo.xcodeproj/project.pbxproj | sort -u)
if ! printf '%s' "$version" | grep -qE '^[0-9][0-9A-Za-z.+~-]*$' || [ "$(printf '%s\n' "$version" | wc -l)" -ne 1 ]; then
	echo "error: expected exactly one Sileo version, got: $version" >&2
	exit 1
fi
echo "$version"
