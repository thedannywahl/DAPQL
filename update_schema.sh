#!/bin/sh

inputfile="llms-full.txt"
outputfile=".github/llms.md"


# Download the full documentation
if ! curl -sSL https://developerdocs.instructure.com/llms-full.txt -o "$inputfile"; then
  echo "Error: Failed to download $inputfile" >&2
  exit 1
fi

# Extract the Data Access Platform section
if ! awk '
  BEGIN { dap = 0; hint = 0 }
  /^# Datasets/ { dap = 1 }
  /^# Query API/ { dap = 0 }
  /\{\% hint style="info" \%\}/ { hint = 1; next }
  /\{\% endhint \%\}/ { hint = 0; next }
  dap == 1 && hint == 0 { print }
' "$inputfile" > "$outputfile"; then
  echo "Error: Failed to extract Data Access Platform section to $outputfile" >&2
  exit 1
else
  rm -f "$inputfile"
  exit 0
fi