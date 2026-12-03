#!/bin/bash

# THIS SCRIPT IS ANALYZE THE ALL LOGS IN THE SYSTEMS 
# REPORT THE ERRORS , WARNING , FAILED LOGIN ATTEPMT 
# AT THE END IT SHOW THE TOTAL COUNT OF EACH STATE

echo -e "ENTER \n 1 FOR ERRORS \n 2 WARNINGS \n 3 FAILED   "
read -p "CHOICE : " c

if ((c==1)); then
	
       grep -i "errors" /var/log/syslog  | tee ./reports/errors.txt
       echo -e "\n-------TOTAL ERRORS : $(wc -l ./reports/errors.txt) "

elif ((c==2)); then
	
       grep -i "warning" /var/log/syslog | tee ./reports/warning.txt
       echo -e "\n------TOTAL WARNINGS : $(wc -l ./reports/warning.txt)"

elif ((c==3)); then
      grep -i "failed"  /var/log/syslog | tee ./reports/failed_operations.txt
      echo -e "\n-----TOTAL FAILS : $(wc -l ./reports/failed_operations.txt) "
else
	echo "Enter valid choice "
fi





