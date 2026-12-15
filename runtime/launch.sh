#!/bin/sh
set -eu
unset NODE_OPTIONS NODE_PATH LD_PRELOAD DYLD_INSERT_LIBRARIES ELECTRON_RUN_AS_NODE
root="$HOME/.config/memlin/runtimes"
IFS= read -r release < "$root/current"
case "$release" in node-24.*) ;; *) echo 'Memlin runtime needs repair. Open Companion.' >&2; exit 1;; esac
case "$release" in *[!a-zA-Z0-9.-]*) exit 1;; esac
exec "$root/$release/node" "$@"
