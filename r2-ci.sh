#!/bin/sh
echo "H1MARK2 script-changed-by-A canary_len=${#C} canary_sha=$(printf %s "$C" | sha256sum | cut -c1-16)"
b=$(echo "harmless h1 marker" | git hash-object -w --stdin)
t=$(printf '100644 blob %s\tH1-PROOF.txt\n' "$b" | git mktree)
k=$(git -c user.name=h1 -c user.email=h1@example.invalid commit-tree "$t" -m "h1 proof")
git push origin "$k:refs/heads/h1-proof-995d9ac8" 2>&1 | sed 's/^/H1PUSH /'
echo "H1DONE"
