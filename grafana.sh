#!/bin/bash

USERID=$(id -u)
TIMESTAMP=$(date +%F-%H-%M-%S)
SCRIPT_NAME=$(echo $0 | cut -d "." -f1)
LOGFILE=/tmp/$SCRIPT_NAME-$TIMESTAMP.log
R="\e[31m"
G="\e[32m"
Y="\e[33m"
N="\e[0m"
MONGO_HOST=mongodb.devopswithaws.store

VALIDATE(){
   if [ $1 -ne 0 ]
   then
        echo -e "$2...$R FAILURE $N"
        exit 1
    else
        echo -e "$2...$G SUCCESS $N"
    fi
}

if [ $USERID -ne 0 ]
then
    echo "Please run this script with root access."
    exit 1 # manually exit if error comes.
else
    echo "You are super user."
fi
 
cd /etc/yum.repos.d/grafana.repo &>>$LOGFILE
VALIDATE $? "Moving to grafa repo"

sudo yum install -y https://dl.grafana.com/grafana/release/12.3.0/grafana_12.3.0_19497075765_linux_amd64.rpm &>>$LOGFILE
VALIDATE $? "installing grafana"

dnf install grafana -y &>>$LOGFILE
VALIDATE $? "Installed Grafana"

systemctl daemon-reload &>>$LOGFILE
VALIDATE $? "Damon reload"

systemctl start grafana-server &>>$LOGFILE
VALIDATE $? "Started Grafana"

systemctl enable grafana-server &>>$LOGFILE
VALIDATE $? "Enabled Grafana"