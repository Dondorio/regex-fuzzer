#!/usr/bin/env bash

for i in "$@"
do
  if [ $i = "--gen" ]; then
    lua main.lua
    echo "generated tests"
    # eww
    cd rust
    cargo run
    echo "tested rust"
    cd ../ts
    node main.ts
    cd ..
    echo "tested ts"
  fi
done

cd gen
paste ./gen.txt ./ts_gen.txt ./rs_gen.txt -d ";" |
  awk -F ";" '{
    if ($2 != $3) {
      # T^T
      print "\033[0m" NR ": " "\033[34m## \033[0m" $1 " \033[34m##\033[33m\t" $2 " != " "\033[31m"$3
    }
  }'
