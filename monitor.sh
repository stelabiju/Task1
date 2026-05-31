#!/bin/bash

#set -x

#Author: stelabiju@gmail.com
#Date:31/05/2026
###################################
#Version: V1
###################################
#This script will report the AWS resource usage.
###################################
#Resources:
#AWS S3
#AWS EC2
#AWS Lambda
#AWS IAM Users
###################################

#List of S3 Buckets

echo "List of S3 buckets"
aws s3 ls

#List of ec2 instanceIds
echo "List of ec2 instanceID"
aws ec2 describe-instances --region ap-south-1 | jq .Reservations[].Instances[].InstanceId

echo "PublicIP"
aws  ec2 describe-instances --region ap-south-1 | jq .Reservations[].Instances[].PublicIpAddress

echo "MAC Address"
aws ec2 describe-instances --region ap-south-1 | jq .Reservations[].Instances[].NetworkInterfaces[].MacAddress

#Lambda Functions
echo "List of lambda function"
aws lambda list-functions --region ap-south-1

#List of IAM Users
echo "List of IAM Users"
aws iam list-users

echo "CPU Usage"
echo
top -bn1 | grep "Cpu(s)"
echo

echo "Memory Usage"
echo
free -h
echo

echo "Disk Usage"
echo
df -h
echo

#END
