#!/bin/bash

version=development
env="development"

if docker ps -a --format '{{.Names}}' | grep "${env}"
then
docker stop ${env} && sudo docker rm ${env}
fi
docker run -it -d -p 8000:8001 --name ${env} sarikakalsait/busapp:${version}
