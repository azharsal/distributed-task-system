#!/bin/bash

USER=sazhar
send_to_server=""
server_pipe="/tmp/server-$USER-inputfifo"

if [ "$1" == "-x" ]; then
    send_to_server="$@"
elif [ "$1" == "-l" ]; then
    send_to_server="$@"
else
    send_to_server="CMD $@"
fi

if [ -p $server_pipe ]; then 
    echo "$send_to_server" > "$server_pipe"
else
    echo "Please start server first"
fi


