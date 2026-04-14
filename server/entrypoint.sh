#!/bin/bash
set -e

echo "Starting QuakeJS Server..."
cd /home/quake/quakejs
exec su -s /bin/bash -c "node build/ioq3ded.js +set fs_game baseq3 +set dedicated 1 +set fs_cdn quake-web +exec server.cfg" quake