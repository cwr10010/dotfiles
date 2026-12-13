# setup docker here
set -gx DOCKER_DEFAULT_PLATFORM linux/amd64
set -gx DOCKER_PATH $HOME/.docker
fish_add_path -gPa $DOCKER_PATH/bin
