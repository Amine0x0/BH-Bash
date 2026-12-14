#!/usr/bin/env bash

# set -x

PROG_NAME=${0}
USAGE="[${PROG_NAME}]: [USAGE] [name] [domain]"
ARGS="$@"
argcount="$#"
ERR_EXITCODE=1
result_buffer=""

name=""
domain=""

parser(){
    if [ "$#" != 2 ];then
        echo "parser() requires 2 arguments for this context"
        return 1
    else
        if [ -n "${1}" ] && [ -n "${2}" ]; then
            return 0
        else
            return 1
        fi
    fi
}

runner(){
    name="${1}"
    domain="${2}"

    parser "${name}" "${domain}"
    checker=$?

    if [ "${checker}" -eq 0 ];then

        result_buffer=$(ping -c 1 ${domain})
        pingstatus="$?"
        if [ "$pingstatus" -eq 0 ];then
            echo "ping success"
            return 0
        else
            echo "ping failure"
            return 1
        fi

    else
        echo "none of the arguments must be empty"
        exit ${ERR_EXITCODE}
    fi

}

dumpcontent() {
    local filename="output.csv"
    if [ -f "${filename}" ]; then
        echo -n "${name}," >> "${filename}"
        echo -n "${domain}," >> "${filename}"
        echo -n "\"$(echo "${result_buffer}" | grep -i "transmitted")\"," >> "${filename}"
        echo "$(date)" >> "${filename}"
        echo "done"
        return 0
    else
        echo "output.csv not found, creating one..."
        touch "${filename}"
        chmod u+rw "${filename}"
        dumpcontent
    fi
}

if [ "${argcount}" != 2 ];then
    echo "${USAGE}"
    exit ${ERR_EXITCODE}
fi 

runner ${1} ${2}
if [ "$?" -eq 0 ];then
    dumpcontent
else
    echo "skipping dump logic"
    exit 1
fi

# set +x