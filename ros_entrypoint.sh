#!/bin/bash
set -e

source "/opt/ros/$ROS_DISTRO/install/setup.bash"
if [ -f "/root/ros2_ws/install/local_setup.bash" ]; then
  source "/root/ros2_ws/install/local_setup.bash"
fi

export ROS_DOMAIN_ID=${ROS_DOMAIN_ID:-0}

echo "ZED ROS 2 Jazzy Image"
echo "---------------------"
echo 'ROS distro: ' "$ROS_DISTRO"
echo 'DDS middleware: ' "$RMW_IMPLEMENTATION"
echo 'ROS 2 Workspaces:' "$COLCON_PREFIX_PATH"
echo 'ROS 2 Domain ID:' "$ROS_DOMAIN_ID"
echo 'Local IPs:' $(hostname -I)
echo "---"
echo 'Available ZED packages:'
ros2 pkg list | grep -E '^zed'
echo "---------------------"
echo 'Example:'
echo '  ros2 launch zed_wrapper zed_camera.launch.py camera_model:=zed2i'
echo "---------------------"
exec "$@"
