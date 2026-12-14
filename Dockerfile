ARG ROS_DISTRO=jazzy
FROM ros:${ROS_DISTRO}-ros-core

# Non-root user that runs the router. Images based on Ubuntu 24.04 (ROS Jazzy and later)
# already ship an "ubuntu" user with UID 1000; create it on older bases.
ARG USERNAME=ubuntu
RUN id -u ${USERNAME} >/dev/null 2>&1 || useradd -m -s /bin/bash ${USERNAME}

# Upgrade and install rmw-zenoh-cpp
RUN apt-get update \
    && apt-get upgrade -y \
    && apt-get install -y --no-install-recommends \
       ros-${ROS_DISTRO}-rmw-zenoh-cpp \
    && rm -rf /var/lib/apt/lists/*

# Copy the zenoh_start.sh into the image and adjust permissions
COPY zenoh_start.sh /zenoh_start.sh
RUN chmod +x /zenoh_start.sh

# Switch from root to user
USER ${USERNAME}

WORKDIR /rmw_zenoh_router

ENV ZENOH_ROUTER_CONFIG_URI=/rmw_zenoh_router/zenoh_router_config.json5
ENV ZENOH_SESSION_CONFIG_URI=/rmw_zenoh_router/zenoh_session_config.json5
ENV RMW_IMPLEMENTATION=rmw_zenoh_cpp
# For more detail, override at run time, e.g. -e RUST_LOG=zenoh=info,zenoh_transport=debug
ENV RUST_LOG=zenoh=info

# Zenoh router TCP listener and multicast scouting
# (documentation only: the container runs with --network=host)
EXPOSE 7447/tcp
EXPOSE 7446/udp

ENTRYPOINT [ "/zenoh_start.sh" ]
