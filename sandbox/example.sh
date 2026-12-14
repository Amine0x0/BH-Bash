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


# if [ $# != 1 ]; then
#     echo "USAGE [${PROG_NAME}]: arg"
#     exit 1
# else
#     TARGET=${1}
#     if [ -z "${TARGET}" ]; then
#         echo "Target cannot be null"
#         exit 1
#     fi
#     echo "[${TARGET}] is set as target"
#     init 2
# fi

watchme="./local.txt"

cleanup(){
    if [ $# != 1 ];then
        echo "arg1 is required to clean the file"
        return
    else
        echo "cleaning up logs..."
        ( > ${1} )
        return 
    fi 
}

watch(){
    local buffer=""

    if [ ! -f "${watchme}" ]; then
        touch ${watchme}
        watch
    fi

    until [ -s "${watchme}" ]; do
        echo "${watchme}: no logs to process"
        sleep 2
    done

    if [ -r "${watchme}" ]; then
        buffer=$(cat ${watchme} | tail -1) 
    fi

    if [ -n "${buffer}" ]; then
        case ${buffer} in
            192.168.*)
                echo "address"
            ;;
            "0.0.0.0")
                echo "local"
            ;;
        esac
        cleanup ${watchme}
        watch
    else
        echo "something went wrong"
    fi

    watch
}

watch
exit 1
