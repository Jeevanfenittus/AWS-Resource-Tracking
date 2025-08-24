#!/bin/bash
##########################
#Author : Jeevan Fenittus S
#Date : 24-Aug-2025
#
#Version : 1
#
#This script will report the AWS Report usage 
#
#########################
set -x

# In this script I am gonna Report the sevices that are in usage in AWS
# I am gonna check the services like ;
#
# AWS S3
# AWS EC2
# AWS Lambda 
# AWS IAM users
#
#I am going to use the AWS CLI command refernce 
#
#
#
# List S3 Buckets 
echo "Print List of S3 Buckets"
aws s3 ls >resourceTracker

# List EC2 Instances
echo "Print List of EC2"
aws ec2 describe-instances | jq '.Reservations[].Instances[].InstanceId'  >resourceTracker

# List AWS Lambda
echo "Print the list of lambda "
aws lambda list-functions  >resourceTracker

# List IAM users
echo "Print the List of IAM users"
aws iam list-users >resourceTracker:q!
