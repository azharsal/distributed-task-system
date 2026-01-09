# #!/bin/bash
# USER=sazhar
# terminate=0
# workers=$(cat /proc/cpuinfo | grep processor | wc -l)
# worker_array=()
# worker_fifos=()
# queue=()
# tasks_finished=0

# server_pipe="/tmp/server-$USER-inputfifo"

# if [ ! -p $server_pipe ]; then 
#     mkfifo "$server_pipe"
# fi

# for (( i=0; i<workers; i++ ))
# do
#     worker_fifos+=("/tmp/worker-$USER-$i-inputfifo")
#     if [ ! -p ${worker_fifos[i]} ]; then
#         mkfifo "${worker_fifos[i]}"
#     fi
#     ./worker.sh $i $server_pipe ${worker_fifos[i]} &
#     worker_array+=(0)
# done


# while [ $terminate != 1 ]
# do
#     if read line; then
#         if [[ $line == CMD* ]]; then
#             queue+=("$line")
#         elif [[ $line == "-l" ]]; then
#             echo "Workers: $workers"
#             echo "Total Tasks Executed: $tasks_finished"
#         elif [[ $line == "-x" ]]; then
#             echo "Shutdown command entered"
#             for (( i=0; i<workers; i++ )); do
#                 echo "-x" > "${worker_fifos[i]}"
#             done 
#             if [ -p "$server_pipe" ]; then
#                 rm "$server_pipe"
#             fi
#             terminate=1
#         elif [[ $line == WORKER* ]]; then
#             worker_id=${line:7}
#             worker_array[$worker_id]=0
#             ((tasks_finished++))
#         else
#             echo "Unknown command: $line"
#         fi
#     fi
#     if [ ${#queue[@]} -gt 0 ]; then
#         for (( i=0; i<workers; i++ )); do
#             if [ ${worker_array[$i]} -eq 0 ]; then
#                 worker_array[$i]=1
#                 echo "${queue[0]}" > "${worker_fifos[i]}"
#                 queue=("${queue[@]:1}")
#                 break
#             fi    
#         done 
#     fi
# done < $server_pipe




#!/bin/bash
USER=sazhar
terminate=0
workers=$(cat /proc/cpuinfo | grep processor | wc -l)
worker_array=()
worker_fifos=()
queue=()
tasks_finished=0

server_pipe="/tmp/server-$USER-inputfifo"

if [ ! -p $server_pipe ]; then 
    mkfifo "$server_pipe"
fi

for (( i=0; i<workers; i++ ))
do
    worker_fifos+=("/tmp/worker-$USER-$i-inputfifo")
    if [ ! -p ${worker_fifos[i]} ]; then
        mkfifo "${worker_fifos[i]}"
    fi
    ./worker.sh $i $server_pipe ${worker_fifos[i]} &
    worker_array+=(0)
done

k=0
while [ $terminate != 1 ]
do
    if read line; then
        if [[ $line == CMD* ]]; then
            queue+=("$line")
        elif [[ $line == "-l" ]]; then
            echo "Workers: $workers"
            echo "Total Tasks Executed: $tasks_finished"
        elif [[ $line == "-x" ]]; then
            echo "Shutdown command entered"
            for (( i=0; i<workers; i++ )); do
                echo "-x" > "${worker_fifos[i]}"
            done 
            if [ -p "$server_pipe" ]; then
                rm "$server_pipe"
            fi
            terminate=1
        elif [[ $line == WORKER* ]]; then
            worker_id=${line:7}
            worker_array[$worker_id]=0
            ((tasks_finished++))
        else
            echo "Unknown command: $line"
        fi
    fi
    if [ ${#queue[@]} -gt 0 ]; then
        # for (( i=0; i<workers; i++ )); do
        if [ ${worker_array[$k]} -eq 0 ]; then
            worker_array[$k]=1
            echo "${queue[0]}" > "${worker_fifos[k]}"
            queue=("${queue[@]:1}")
            k=$(( (k + 1) % workers ))
        fi

        # done 
    fi
done < $server_pipe
