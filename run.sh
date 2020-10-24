#!/usr/bin/env bash
# needed to override JAVA_HOME during the execution of the script, in case JDK11 isn't default
export JAVA_HOME=/Library/Java/JavaVirtualMachines/openjdk-11.jdk/Contents/Home/

build_images=0
for arg in "$@"
do
    if [[ $arg == "--build" ]]; then
      echo "[script] Rebuilding the images..."
      build_images=1
    fi
done

if [[ "$(docker inspect custom-postgres:latest 2> /dev/null)" == "[]" || $build_images == 1 ]]; then
  docker build -t custom-postgres ./postgres/
fi

if [[ "$(docker inspect pigeon-rest:latest > /dev/null 2>&1)" == "[]" || $build_images == 1 ]]; then
  echo "jajajajajaja"
  mvn clean package
  docker build -t pigeon-rest .
fi

docker-compose up --build