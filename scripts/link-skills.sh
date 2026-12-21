#!/usr/bin/env bash
set -eu

usage() {
    echo "Usage: link-skills.sh [--dry-run] [--with-nix] [DIRECTORY ...]"
    echo "Link skills/engineering and skills/meta (include skills/nix with --with-nix) into the given directories (default: ~/.agents/skills)."
}

dry_run=false
with_nix=false
while (( $# )); do
    case $1 in
        -h|--help) usage; exit 0 ;;
        --dry-run) dry_run=true ;;
        --with-nix) with_nix=true ;;
        *) break ;;
    esac
    shift
done
if (( $# == 0 )); then
    set -- "$HOME/.agents/skills"
fi
for target in "$@"; do
    if [[ -z $target || $target == -* ]]; then
        usage >&2
        exit 2
    fi
done

root=$(CDPATH="" cd -P -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
shopt -s nullglob
skills=()
sources=("$root"/skills/engineering/* "$root"/skills/meta/*)
if "$with_nix"; then
    sources+=("$root"/skills/nix/*)
fi
for src in "${sources[@]}"; do
    if [[ -d $src && -f $src/SKILL.md ]]; then
        skills+=("$src")
    fi
done
if (( ${#skills[@]} == 0 )); then
    echo "No skills found in $root/skills" >&2
    exit 1
fi

status=0
for target in "$@"; do
    if [[ ! -d $target ]]; then
        if [[ -e $target || -L $target ]]; then
            echo "Not a directory: $target" >&2
            status=1
            continue
        fi
        if ! "$dry_run"; then
            mkdir -p "$target"
        fi
    fi

    for src in "${skills[@]}"; do
        dest=${target%/}/${src##*/}
        if [[ -L $dest && $dest -ef $src ]]; then
            echo "Already linked: $dest"
        elif [[ -e $dest || -L $dest ]]; then
            echo "Conflict, kept existing path: $dest" >&2
            status=1
        elif "$dry_run"; then
            echo "Would link: $dest -> $src"
        else
            ln -s "$src" "$target/"
            echo "Linked: $dest -> $src"
        fi
    done
done
exit "$status"
