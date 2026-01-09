#!/bin/bash
USER=sazhar
worker=$1
server_pipe=$2
incoming_pipe=$3
terminate=0
result_log="/tmp/worker-$USER.${worker}.log"

if [ -f "$result_log" ]; then
    > "$result_log"
fi


while [ $terminate != 1 ] 
do
    if read line; then
        if [[ $line == CMD* ]]; then
            command=${line:4}
            eval "$command">"$result_log"
            if [ -p "$server_pipe" ]; then
                echo "WORKER $worker" > "$server_pipe"
            fi
        elif [[ $line == "-x" ]]; then
            if [ -p "$incoming_pipe" ]; then
                rm "$incoming_pipe"
            fi
            terminate=1
        else
            echo "Unknown command: $line"
        fi
    fi
done  < $incoming_pipe
