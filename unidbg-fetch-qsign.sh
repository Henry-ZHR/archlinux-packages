#!/bin/bash

function get_classpath() {
  local jars=(/usr/share/java/unidbg-fetch-qsign/*.jar)
  local IFS=:
  echo "${jars[*]}"
}

exec /usr/bin/java -classpath "$(get_classpath)" MainKt "$@"
