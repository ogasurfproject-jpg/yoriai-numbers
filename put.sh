#!/bin/sh
# puts files into the release $RELEASE; a file that is there half is written again
set -eu
for k in 1 2 3 4 5 6; do
  if gh release upload "$RELEASE" "$@" --clobber; then exit 0; fi
  echo "upload $k did not go through" >&2; sleep $((k * 30))
done
exit 1
