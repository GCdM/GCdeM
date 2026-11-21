function spi --description 'Run pi in a Podman container with the current project mounted'
    if test "$argv[1]" = update
        podman build -t localhost/pi "$HOME/.pi/container"
        return
    end
    podman run --rm -it \
        -e TERM \
        -v "$HOME/.pi:/root/.pi" \
        -v "$PWD:/workspace" \
        localhost/pi $argv
end
