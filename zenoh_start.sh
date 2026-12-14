#!/bin/bash

echo "Starting zenoh_start.sh"

source /opt/ros/${ROS_DISTRO}/setup.bash

# Exec rmw_zenohd directly (not via `ros2 run`) so it becomes the direct child of
# docker-init and receives SIGINT/SIGTERM, shutting down cleanly. `ros2 run` swallows
# SIGINT and dies on SIGTERM, leaving rmw_zenohd to be SIGKILLed.
exec /opt/ros/${ROS_DISTRO}/lib/rmw_zenoh_cpp/rmw_zenohd
