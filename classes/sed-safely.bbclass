sed_safely() {
    (
        pattern="$1"
        shift

        cd "${S}" || exit 1

        # Keep only the files that exist (wildcards expand here, inside ${S})
        set -- $(ls -1d -- $@ 2>/dev/null)
        [ $# -gt 0 ] || exit 0

        sed -i -e "$pattern" -- "$@"
    )
}
