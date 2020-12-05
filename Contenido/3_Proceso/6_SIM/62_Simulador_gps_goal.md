### Prendemos

    docker run -p 6080:80 --device=/dev/input/js0 rosagriculture/tractor_sim

![Image](http://i.imgur.com/2GuFGiZ.png)

ponemos en la barra del navegador http://localhost:6080

![Image](http://i.imgur.com/Ahhj4GN.png)

abrimos el ROS Lawn Tractor..

![Image](http://i.imgur.com/wHdGR8P.png)

![Image](http://i.imgur.com/RMf51cI.png)

### gps-goal

Instalamos los paquetes que nos faltan

    $ sudo apt-get install ros-kinetic-gps-goal hugin-tools enblend

    $ sudo apt-get install ros-kinetic-swri-transform-util

Nos aseguramos [donde estamos](https://www.google.com/maps/place/35%C2%B053'07.6%22S+62%C2%B042'30.3%22W/@-35.8855343,-62.7083453,43m/data=!3m1!1e3!4m5!3m4!1s0x0:0x0!8m2!3d-35.885455!4d-62.7084063)..

![image](http://i.imgur.com/KTYkh62.png)

y estamos en latitud: -35.885455 longitud: -62.7084063 .. ese es nuestro punto de partida...

pero queremos ir a otro lado, no..? esa es la gracia.. Marcamos un puntos en el mapa, cerquita.. tampoco exageremos..



Elegimos a donde queremos ir en google maps, por ejemplo [acá](https://goo.gl/maps/rxA9w8v4TwbXjH8t8)

![image](http://i.imgur.com/brL5hrw.png)

que es latitud -35.885442 longitud -62.707933..

Ahora que tenemos todos los datos vamos a ejecutar.. Abrimos terminator porque vamos a usar ter ventanas en la CLI. En la primera ponemos..

    $ roslaunch gps_goal gps_goal.launch

![image](http://i.imgur.com/Kd4hppc.png)

En la segunda.

    $ rostopic pub /local_xy_origin geometry_msgs/PoseStamped '{ header: { frame_id: "/map" }, pose: { position: { x: -62.7084063, y: -35.885455 } } }' -1

![image](http://i.imgur.com/9xQWK1K.png)

y en la tercera...

    $ rostopic pub /gps_goal_fix sensor_msgs/NavSatFix "{latitude: -35.885442, longitude: -62.707933}" -1

![image](http://i.imgur.com/zbbrRjj.png)


y una vez que fuimos, tenemos que volver. Entonces en la tercera terminal ejecutamos..

    $ rostopic pub /gps_goal_fix sensor_msgs/NavSatFix "{latitude: -35.885455, longitude: -62.7084063}" -1

y así quedó...


![image](https://media.giphy.com/media/yJsnOLRuhRTNc4kDaB/giphy.gif)


![image](https://media.giphy.com/media/FU3Ls2S9vo91jWKYLc/giphy.gif)
