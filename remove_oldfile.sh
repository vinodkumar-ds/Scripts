#!/bin/bash
echo
echo
echo " Script to remove the olde files more than 7 days " 
echo
echo
echo " Enter directory " 
read dir
echo
echo " Enter days " 
read days
if [ -d "$dir" ]
then
     echo "Directory exists"
else
     echo "Directory does not exist"
     exit 1
fi
echo 
find $dir -type f -mtime +$days -exec echo deleting {} \;
count=$(find $dir -type f -mtime +$days | wc -l)
echo
echo "Number of files older than $days days : $count"
echo

