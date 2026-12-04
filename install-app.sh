#!/bin/bash

apt-get update -yq
apt-get install python3-pip -yq

mkdir -p /app
rm -rf devops_todolist_terraform_task
git clone https://github.com/Nicotqq/devops_todolist_terraform_task.git
cp -r devops_todolist_terraform_task/app/* /app
chmod +x /app/start.sh

mv /app/todoapp.service /etc/systemd/system/
systemctl daemon-reload
systemctl start todoapp
systemctl enable todoapp