xhost +
docker run \
    --rm \
    --gpus all \
    --privileged \
    --device=/dev/video0:/dev/video0 \
    --device=/dev/video1:/dev/video1 \
    -v /dev/bus/usb:/dev/bus/usb \
    -v /tmp/.X11-unix:/tmp/.X11-unix \
    -v "${PWD}/apps":/home/apps/ \
    -e DISPLAY=${DISPLAY:-:0} \
    -p 9898:9898 \
    -p 6006:6006 \
    --network="host" \
    --add-host=host.docker.internal:host-gateway \
    johnsonhk88/nvidia-cuda-pytorch-tensorflow-llm