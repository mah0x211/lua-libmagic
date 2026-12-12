#!/usr/bin/env sh

set -ex

mkdir -p ./coverage
# keep only the sources under ./src; files outside it, such as
# the Lua headers, are dropped while the data is captured
lcov -c -d ./src --no-external -o coverage/lcov.info
