### Prendemos

    docker run -p 6080:80 --device=/dev/input/js0 rosagriculture/tractor_sim

![Image](http://i.imgur.com/2GuFGiZ.png)

ponemos en la barra del navegador http://localhost:6080

![Image](http://i.imgur.com/Ahhj4GN.png)

abrimos el ROS Lawn Tractor..

![Image](http://i.imgur.com/wHdGR8P.png)

![Image](http://i.imgur.com/RMf51cI.png)

Vamos a ver el RobotModel y mas especificamente el GPS

![Image](http://i.imgur.com/sIjSmzl.png)

abrimos terminator

![Image](http://i.imgur.com/eeiFg2V.png)

y vamos a buscar nuestra posicion de gps falsa..

    $ rostopic echo /false_gps

![Image](http://i.imgur.com/swPE5ML.png)

Ese valor inicial es el de mi casa. Lo cargue desde el archivo

    nano /root/tractor_ws/src/ros_lawn_tractor/lawn_tractor_sim/scripts/odom_to_lla.py



![Image](http://i.imgur.com/bEfPsC7.png)

La orientación del tractor es [esta](https://goo.gl/maps/XzWZTHsk2JTm6S7r8)..

![image](http://i.imgur.com/0pxlARC.png)

olat = -35.885455
olon = -62.708406

## orientación simulador

Dentro de la simulación esta ubicado el tractor de la siguiente forma..

![Image](http://i.imgur.com/vYrIQwt.png)
