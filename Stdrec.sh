#!/bin/bash

file="student.txt"

touch $file

while true
do
echo "student record system"
echo "select option"
echo "1. Add student"
echo "2. View all students"
echo "3. Search student"
echo "4. Delete student"
echo "5. Exit"
echo "Enter choice"

read ch

case $ch in

1)
echo "Enter roll no:"
read roll
echo "Enter name:"
read name
echo "Enter marks:"
read marks

echo "$roll|$name|$marks" >> $file
echo "Record Added!"
;;

2)
echo "All records:"
cat $file
;;

3)
echo "Enter name to search:"
read search
grep "$search" $file
;;

4)
echo "Enter roll no to delete:"
read del
grep -v "^$del|" $file > temp.txt
mv temp.txt $file
echo "Record Deleted!"
;;

5)
echo "Exiting..."
break
;;

*)
echo "Invalid choice"
;;

esac

done
