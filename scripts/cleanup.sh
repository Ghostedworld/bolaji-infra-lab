#!/bin/bash

BASE_DIR="$(cd "$(dirname ${BASH_SOURCE[0]})/.." && pwd)"
LOG_DIR=$BASE_DIR"/logs"

find $LOG_DIR -iname "*txt" -mtime +3 -exec rm {} \;
