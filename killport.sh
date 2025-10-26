#!/bin/bash

if [ $# -eq 0 ]; then
  echo "Usage: $0 <port>"
  exit 1
fi

port=$1

pid=$(lsof -i :$port | awk 'NR==2 {print $2}')

if [ -n "$pid" ]; then
  echo "Killing process $pid on port $port"
  kill $pid
else
  echo "No process found on port $port"
  exit 1
fi

if [ $? -eq 0 ]; then
  echo "Process $pid on port $port was successfully killed"
  exit 0
else
  echo "Failed to kill process $pid on port $port"
  exit 1
fi
