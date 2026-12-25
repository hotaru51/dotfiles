#!/bin/bash

echo "post install docker for colima"

if [ ! -d ${HOME}/.docker/cli-plugins ]; then
    echo "create docker cli-plugins directory [${HOME}/.docker/cli-plugins]"
    mkdir -p ${HOME}/.docker/cli-plugins
fi

if command -v docker-compose 2>&1; then
    echo "create symlink [${HOME}/.docker/cli-plugins/docker-compose]"
    ln -sfn $(which docker-compose) ${HOME}/.docker/cli-plugins/docker-compose
fi

if command -v docker-buildx 2>&1; then
    echo "create symlink [${HOME}/.docker/cli-plugins/docker-buildx]"
    ln -sfn $(which docker-buildx) ${HOME}/.docker/cli-plugins/docker-buildx
fi
