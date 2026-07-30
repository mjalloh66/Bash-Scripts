#!/bin/bash


time=$(date +%m-%d-%y_%H_%M_%S)
Backup_file=/home/mjd66/bash
Dest=/home/mjd66/backup
filename=file-backup-$time.tar.gz
LOG_FILE="/home/mjd66/backup/logfile.log"

S3_BUCKET="my-backup-bucket"
FILE_TO_UPLOAD="$Dest/$filename"

if ! command -v aws &> /dev/null
then
	echo "AWS CLI is not installed. Please install it first. " | tee -a "$LOG_FILE"
	exit 2
fi	

if [ $? -ne 2 ]
then
  if [ -f $filename ]
  then
	echo "Error file $filename already exists! " | tee -a "$LOG_FILE"
  else
	tar -czvf "$Dest/$filename" "$Backup_file"
       echo 
       echo "Backup Completed succesfully. Back file: $Dest/$filename " | tee -a "$LOG_FILE"
       echo
       aws s3 cp "$FILE_TO_UPLOAD" "s3://$S3_BUCKET/" --endpoint-url=http://127.0.0.1:5000
 

 fi
fi 

if [ $? -eq 0 ]
then
	echo 
	echo "File Uploaded successfuly to the S3 bucket: $S3_BUCKET " | tee -a "$LOG_FILE"
else 
	echo " File upload to s3 failed " | tee -a "$LOG_FILE"
fi	
