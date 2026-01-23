#!/bin/bash

workers=$(cat /proc/cpuinfo | grep processor | wc -l)

echo "Test 1: Running a simple test to see if basic communication is present between server/worker/submitter"
echo ""
./server.Sh &
sleep 2
./submitJob.sh ls
sleep 1
./submitJob.sh -l
./submitJob.sh -x 

sleep 1
echo ""
echo "Test 2: Making all workers busy than qeueing up tasks"
echo ""

./server.sh &
sleep 2
for (( i=0; i<workers; i++ )); do
    ./submitJob.sh ./timedCountdown.sh 4
done 
./submitJob.sh ./timedCountdown.sh 5
sleep 10
./submitJob.sh -l
./submitJob.sh -x

sleep 1
echo ""
echo "Test 3: Shutdown before task finishes executing"
echo ""

./server.sh &
sleep 2
./submitJob.sh ./timedCountdown.sh 5
sleep 1
./submitJob.sh -l
./submitJob.sh -x


