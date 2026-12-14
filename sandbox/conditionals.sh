#!/usr/bin/env bash

PROG_NAME="{$0}"
args="{$@}"
TARGET=""

# set -x

echo "[${PROG_NAME}]: started..."

init(){
    local target=".wink.txt"
    if [ -f "${target}" ]; then
        echo "IWASHERE" > ${target}
        echo "done."
        return
    else
        if (touch "${target}"); then
            chmod 777 ${target}
            init
        else
            echo "cannot create ${target}"
            return 
        fi
        echo "done"
    fi
}


if [ $# != 1 ]; then
    echo "USAGE [${PROG_NAME}]: arg"
    exit 1
else
    TARGET=${1}
    if [ -z "${TARGET}" ]; then
        echo "Target cannot be null"
        exit 1
    fi
    echo "[${TARGET}] is set as target"
    init 2
fi 

set +x