function spi --description 'Run pi in a Podman container with the current project mounted'
    if test "$argv[1]" = update
        set -l ver (curl -fsSL https://registry.npmjs.org/@earendil-works/pi-coding-agent/latest | jq -r .version)
        podman build --build-arg PI_VERSION="$ver" -t localhost/pi "$HOME/.pi/container"
        return
    end

    set -l wt "$HOME/Code/.worktrees/"(string replace "$HOME/Code/" "" "$PWD")
    mkdir -p "$wt"

    podman run --rm -it \
        -e TERM \
        -v "$HOME/.pi:/root/.pi" \
        -v "$wt:$wt" \
        -v "$PWD:$PWD" \
        -w "$PWD" \
        localhost/pi $argv
end
