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

find $dir -type f -mtime +$days -exec echo deleting {} \;
