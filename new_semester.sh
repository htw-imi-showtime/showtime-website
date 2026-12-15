#!/bin/sh

set -e

if [ "$#" -ne 2 ]; then
  echo "Usage: ./new_semester.sh <semester> <archive-semester>"
  echo "Replace <semester> with a semester abbreviation, e.g. 'ws21' for 'winter semester 2021'"
  echo "e.g. ./new_semester.sh ws23 ss22"
  exit 1
fi
sem=$1
lastsem=$2

# next semester
# Check if semester params are valid
(echo "$sem" | grep -Eq "^(ws|ss)[0-9]{2}$") || (echo "Error: Invalid semester passed: $sem" && exit 2)
(echo "$lastsem" | grep -Eq "^(ws|ss)[0-9]{2}$") || (echo "Error: Invalid semester passed: $lastsem" && exit 2)

# Update the semester set in the config file
sed -i -E "s/current_semester = \".*\"/current_semester = \"$sem\"/" config/_default/config.toml
# Update the semester set in the config file
sed -i -E "s/archive_path = \".*\"/archive_path = \"$lastsem\"/" config/_default/config.toml

# emtpy the schedule
printf "[[slot]]\\ntitle = \"The schedule will be published soon.\"" > data/schedule.toml
# Create a new project folder for this semester
hugo new --kind semester $1

# this does not contain the project templates anymore!

# the project pages can be created with:
# hugo new --kind project ws24/bachelor/b3-myproject
# hugo new --kind project ws24/master/m3-the-short-project-name

