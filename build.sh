#!/bin/bash

VERSION=10
# Tag = date of the Stata files (2010-06-10: final 10.1 update; 2007-06-26: original 10.0)
[[ -z $1 ]] && TAG=2010-06-10 || TAG=$1
MYHUBID=sscng
MYIMG=stata${VERSION}

DOCKER_BUILDKIT=1 docker build  . \
  -t $MYHUBID/${MYIMG}:$TAG

echo "Ready to push?"
echo "  docker push  $MYHUBID/${MYIMG}:$TAG"
read answer
case $answer in 
   y|Y)
   docker push  $MYHUBID/${MYIMG}:$TAG
   ;;
   *)
   exit 0
   ;;
esac


