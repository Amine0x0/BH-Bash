#!/usr/bin/env bash


# Write a script that does the following:
# 1. Accepts two arguments on the command line and assigns them to variables. The first argument should be your first name, and the second
# should be your last name.
# 2. Creates a new file named output.txt.
# 3. Writes the current date to output.txt by using the date command. (Bonus
# points if you can make the date command print the date in the DD-MM-YYYY
# format; use man date to learn how this works.)
# 4. Writes your full name to output.txt.
# 5. Makes a backup copy of output.txt, named backup.txt, using the cp command. (Use man cp if you aren’t sure of the command’s syntax.)
# 6. Prints the content of the output.txt file to the standard output stream.

backupfile(){
    local FILENAME="backup.txt"
    cp output.txt ${FILENAME}
}

PROG_NAME=${0}
FIRSTNAME=${1}
LASTNAME=${2}

formatted_date=$(date +%d-%m-%y)
OUTPUT="output.txt"

touch ${OUTPUT}
echo "DATE: ${formatted_date}" >> ${OUTPUT}
echo "USER: ${FIRSTNAME} ${LASTNAME}" >> ${OUTPUT}
backupfile
cat ${OUTPUT} 2> /dev/null
exit 0