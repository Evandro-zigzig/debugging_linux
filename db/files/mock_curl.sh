#!/bin/bash
if [[ "$*" == *"health"* ]]; then
    cat /root/health_response.txt
else
    cat /root/db_response.txt
fi
