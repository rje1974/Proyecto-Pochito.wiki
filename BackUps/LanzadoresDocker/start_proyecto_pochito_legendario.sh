# This is not the safest way however, as you then compromise the access control to X server on your host
xhost +local:root # for the lazy and reckless

# This is the main docker run
docker run -it --env="DISPLAY" --network="host" --privileged -v /dev:/dev --env="QT_X11_NO_MITSHM=1" --volume="/home/rje1974/bridgetodocker:/root/bridgetohost:rw" rje1974/proyecto_pochito:simulador


export containerId=$(docker ps -l -q)

# Close security hole:
xhost -local:root
