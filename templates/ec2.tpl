#!/bin/bash

apt-get update -y
apt-get install -y nginx aws-cli

rm /var/www/html/index.nginx-debian.html
aws s3 sync s3://${bucket_name} /var/www/html