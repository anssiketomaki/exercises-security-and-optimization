#!/bin/sh

# assume user having logged in to docker hub in terminal:
# 'docker login'
# ...before using this script.

if [ "$#" -ne 2 ]; then
  echo "Usage: ./builder.sh <github-repo> <docker-image>"
  exit 1
fi

error() {
    if [ $? -ne 0 ]; then
    echo "Error!"
    exit 122
    fi
}

get() {
    local repo_url="https://github.com/${1}"
    local dir_name="${1##*/}"
    dir_name="${dir_name%.git}"

    echo "=> Getting ${1}"
    git clone "${repo_url}"
    cd "${dir_name}"
    echo "...get complete!"
}

build(){
    local img="${1}"
    local repo="${img#*/}"
    echo "=> building ${1}"
    docker build -t "${repo}" .
    echo "...build complete"
}

tag(){
    local ref="${1}"
    local rep="${ref#*/}"
    echo "=> Tagging build image"
    docker tag "${rep}" "${ref}"
    echo "...tag complete"
}

push() {
    echo "=> Pushing ${1}"
    docker push "${1}"
    echo "...push complete!"
}

get "${1}"
error
build "${2}"
error
tag "${2}"
error
push "${2}"
error
echo
exit 0
