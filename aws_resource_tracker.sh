#!/bin/bash

###########################
# Author : Sonu Sharma
# Date : -
# Version v1
# this script will provide the AWS resource usage

###########################

set -x
set -e
set -o pipefail


#AWS S3
# AWS EC2
# AWS Lambda
# AWS iAM Users

# list s3 buckets
{
echo "print list of s3 bucket"
aws s3 ls 

# list EC2 instances
echo "print list of Ec2 instances"
aws ec2 describe-instances | jq '.Reservations[].Instances[].InstanceId'

# list aws lambda
echo "print list of lambda"
aws lambda list-functions | jq '.Functions[].FunctionName'

# list iAM users
echo "print list of iAM users"
aws iam list-users | jq '.Users[].UserName'

} >> resourceTracker

