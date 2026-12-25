#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
ruby scripts/check-matrix.rb
