#!/bin/bash

BASE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
LOGS_DIR="$BASE_DIR/logs"
SOURCES_DIR="$BASE_DIR/sources"
SCRIPTS_DIR="$BASE_DIR/scripts"

logrotate_file_name="bolaji-infra-lab"
systemd_file_name="morning_report.service"
timer_file_name="morning_report.timer"

user_name="$(whoami)"

systemd_dir="/etc/systemd/system"
logrotate_dir="/etc/logrotate.d"

morning_report_file="$SCRIPTS_DIR/morning_report.sh"

systemd_file="$SOURCES_DIR/$systemd_file_name"
logrotate_file="$SOURCES_DIR/$logrotate_file_name"
timer_file="$SOURCES_DIR/$timer_file_name"

sudo cp $logrotate_file $logrotate_dir && sudo cp $systemd_file $systemd_dir && sudo cp $timer_file $systemd_dir

sudo sed -i "s|tobereplaced|$LOGS_DIR|g" "$logrotate_dir/$logrotate_file_name"
sudo sed -i "s|change_user|$user_name|g" "$systemd_dir/$systemd_file_name" && sudo sed -i "s|change_execStart|$morning_report_file|g" "$systemd_dir/$systemd_file_name"

sudo systemctl daemon-reload
sudo systemctl enable --now morning_report.timer
