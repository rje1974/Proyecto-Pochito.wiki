Y aparecio Docker y cambio todo.. Lo de abajo es viejo porque ahora como todo es "DOCKER" ya armamos una imagen.

Instalación de portainer.io es por [aca](https://www.portainer.io/installation/)..


$ sudo docker pull rje1974/proyecto_pochito:tractor

$ docker run -it  --network="host" --privileged -v /dev:/dev  rje1974/proyecto_pochito:tractor
