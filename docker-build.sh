#!/bin/bash

version=testing

 docker build -t sarikakalsait/busapp:${version} .
 docker push sarikakalsait/busapp:${version}
