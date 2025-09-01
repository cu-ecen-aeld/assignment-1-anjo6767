#!/bin/sh
# writer.sh
# Usage: ./writer.sh <writefile> <writestr>
# Creates/overwrites <writefile> (making parent dirs as needed) with <writestr>.

# Check args
# Expect exactly 2 arguments. If not, print error to stderr and exit 1.
if [ $# -ne 2 ]; then
    echo "Error: two arguments required: <writefile> <writestr>" >&2
    exit 1
fi

writefile=$1    #full path to the file to write
writestr=$2	#string to write into that file

# dirname extracts the directory component from the full path.
# mkdir -p creates the directory if missin (no error if it already exists).
dirpath=$(dirname "$writefile")
if ! mkdir -p "$dirpath"; then
    echo "Error: failed to create directory '$dirpath'." >&2
    exit 1
fi


# The redirection (>) overwrites the file atomically 
#!: if the write fails, print error and exit 1.
if ! printf "%s" "$writestr" > "$writefile"; then
    echo "Error: failed to write to file '$writefile'." >&2
    exit 1
fi

# Success -> exit 0 implicitly

