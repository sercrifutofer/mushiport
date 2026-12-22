#!/bin/sh
# PORT_ADMIN_KEY is required for the ban endpoint; set it in your environment.
cd "$(dirname "$0")"
exec python3 port.py
