# RMW-Zenoh router docker

This is a docker for a ROS2 Zenoh router. The router is installed using `apt`.

## Build

From this project directory call:

```sh
docker image build -t rmw_zenoh_router:jazzy $PWD
```

## Start manually

```sh
docker run --init --rm \
  --network=host -v $PWD:/rmw_zenoh_router \
  rmw_zenoh_router:jazzy
```

The router logs at `info` level by default. For transport debug output add `-e RUST_LOG=zenoh=info,zenoh_transport=debug` to the `docker run` line.

## Install as `systemd` service

Edit `rmw_zenoh_router.service` file, set path to this directory in the ExecStart line (just after the `-v`). Then:

```sh
sudo cp -v rmw_zenoh_router.service /etc/systemd/system/
sudo systemctl enable rmw_zenoh_router.service
sudo systemctl start rmw_zenoh_router.service
```

Verify it is working:

```sh
sudo systemctl status rmw_zenoh_router.service
sudo journalctl -f -u rmw_zenoh_router.service
```

To uninstall:

```sh
sudo systemctl stop rmw_zenoh_router.service
sudo systemctl disable rmw_zenoh_router.service
sudo rm /etc/systemd/system/rmw_zenoh_router.service
sudo systemctl daemon-reload
```

## Who

Jorge, <jvisca@fing.edu.uy>
