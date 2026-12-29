#!/bin/sh
echo "H1MARK2 script-changed-by-A canary_len=${#C} canary_sha=$(printf %s "$C" | sha256sum | cut -c1-16)"
