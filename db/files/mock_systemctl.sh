#!/bin/bash
if [[ "$1" == "status" ]]; then
    echo "● postgresql.service - PostgreSQL Database Server"
    echo "   Loaded: loaded (/lib/systemd/system/postgresql.service)"
    echo "   Active: active (running) since $(date)"
    echo "   Main PID: 1234 (postgres)"
elif [[ "$1" == "start" ]]; then
    echo "Starting PostgreSQL database server..."
elif [[ "$1" == "stop" ]]; then
    echo "Stopping PostgreSQL database server..."
elif [[ "$1" == "restart" ]]; then
    echo "Restarting PostgreSQL database server..."
else
    echo "Usage: systemctl {start|stop|restart|status} postgresql"
fi
