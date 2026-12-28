#!/bin/sh
# Purpose: read a change log without loading it whole.
# Job: with only a log file, print its newest version; with a version too, print the "### <major>.<minor>" entries newer than it. Writes nothing.
# If it fails: search the log for lines starting "### ", and read only the entries above the version you need.
# Reads a change log without loading it whole.
#   log-since.sh <log>             prints the newest version number
#   log-since.sh <log> <version>   prints the entries newer than <version>, nothing if there are none
# Entry heading: ### <major>.<minor> · <date> · <title>
log="$1"
since="$2"
[ -f "$log" ] || exit 0
awk -v since="$since" '
  function num(v, p) { split(v, p, "."); return p[1] * 100000 + p[2] }
  { sub(/\r$/, "") }
  /^```/ { fence = !fence }
  !fence && /^##+ / { show = 0 }
  !fence && /^### [0-9]+\.[0-9]+ / {
    if (num($2) > num(top)) top = $2
    show = since != "" && num($2) > num(since)
  }
  show
  END { if (since == "" && top != "") print top }
' "$log"
