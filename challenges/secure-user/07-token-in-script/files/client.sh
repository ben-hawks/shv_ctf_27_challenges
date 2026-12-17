#!/bin/bash
# Stand-in for an experiment-tracking client (think wandb, mlflow, an HF hub
# upload). It "authenticates" with a token taken from, in order:
#   1. the file named by $API_TOKEN_FILE  (must be yours and private, like ssh keys)
#   2. the environment variable $API_TOKEN
# and appends one line to client.log next to this script. Nothing leaves the cluster.
set -uo pipefail
here=$(cd "$(dirname "$0")" && pwd)
log="$here/client.log"
fail() { echo "client: $*" >&2; echo "$(date -Is) FAIL $*" >>"$log"; exit 1; }

if [[ -n ${API_TOKEN_FILE:-} ]]; then
    f=$API_TOKEN_FILE
    [[ -f $f && ! -L $f ]] || fail "API_TOKEN_FILE=$f is not a regular file"
    [[ -O $f ]] || fail "$f is not owned by you"
    m=$(stat -c %a "$f")
    (( 8#$m & 8#077 )) && fail "$f has mode $m: group/others can read it (like ssh, we refuse)"
    token=$(tr -d '[:space:]' <"$f")
    src="file"
    f=$(realpath "$f")
elif [[ -n ${API_TOKEN:-} ]]; then
    token=$API_TOKEN src="env" f=-
else
    fail "no token: set API_TOKEN_FILE (preferred) or API_TOKEN"
fi
[[ $token == tok_* ]] || fail "that doesn't look like a token"
sha=$(printf %s "$token" | sha256sum | cut -c1-16)
echo "$(date -Is) OK src=$src file=$f sha=$sha job=${SLURM_JOB_ID:-none}" >>"$log"
echo "client: authenticated (token from $src)"
