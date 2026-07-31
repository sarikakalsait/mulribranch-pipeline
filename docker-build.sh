#!/bin/bash

version=development

 docker build -t sarikakalsait/busapp:${version} .
 docker push sarikakalsait/busapp:${version}
