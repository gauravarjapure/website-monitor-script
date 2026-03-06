#!/bin/bash

# ===============================
# Website Monitoring Script
# Author: Gaurav Arjapure
# ===============================

#!/bin/bash

URL=$1
LOG_FILE="website_status.log"

STATUS=$(curl -o /dev/null -s -w "%{http_code}" $URL)

TIME=$(date "+%Y-%m-%d %H:%M:%S")

if [[ "$STATUS" == "200" || "$STATUS" == "301" || "$STATUS" == "302" ]]
then
    echo "$TIME : Website UP ($URL) Status: $STATUS" >> $LOG_FILE
else
    echo "$TIME : ALERT! Website DOWN ($URL) Status: $STATUS" >> $LOG_FILE
fi
