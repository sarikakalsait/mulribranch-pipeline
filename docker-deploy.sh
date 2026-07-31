#!/bin/bash

version=testing
env="testing"

if docker ps -a --format '{{.Names}}' | grep "${env}"
then
docker stop ${env} && sudo docker rm ${env}
fi
docker run -it -d -p 8002:8001 --name ${env} sarikakalsait/busapp:${version}
