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

if [ "$count" = 0 ]
then 
	echo " No old files were found "
	exit 0
fi

echo
echo "Number of files older than $days days : $count"
echo
echo
echo "Do you want to delete these files? yes/no"
read confirm
if [ "$confirm" = "yes" ]
then
	find $dir -type f -mtime +$days -delete 
	echo
	echo " Clean up completed "
else
	echo
	echo "No files were deleted "
fi

