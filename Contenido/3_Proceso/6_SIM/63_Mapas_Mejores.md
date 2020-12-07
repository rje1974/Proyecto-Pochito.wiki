Me pareció importante que el mapa que uso en el SIM sea algo mas parecido a la realidad. Pues como tengo como objetivo poder trasladar lo que hago en el SIM al tractor físico, este es un paso pequeño pero que por lo menos da la posibilidad de visualizar los obstáculos dentro del simulador e ir diseñando circuitos que tengan una relación mas apropiada con la realidad del terreno. Si bien hasta el momento y por lo que entiendo rviz o la implementación de ROS-A de este no puede tener info 3D del terreno y es todos sobre un plano 2D de navegación.
Otros miembros del ROS-A ya lo tienen en sus simuladores. Yo tome como base [las notas](https://docs.google.com/document/d/1eyQjjJAu46pnuwzMmEBMC7f21j6xeEQngK86l99is6Y/edit) que tomó Al Jones y que estan en el [drive del grupo de slack de ROS-A](https://drive.google.com/drive/folders/19LhkZiNeAoyKZX2OiOa8pUr3p2K_fKfV?usp=sharing). Al tambien tomó como referencia varios artículos, que se van mencionando a lo largo de este.

## espacio
Esto esta basado en lo que usaría para desplegar el primer viaje del rover. Lo que me queda cerca de mi casa. Entonces:

La imágen que voy a usar es [esta](http://i.imgur.com/ABXy942.png) que posee un ancho de 977 pixels y un alto de 852 pixels..

![image](http://i.imgur.com/ABXy942.png)

tiene una superficie de aproximadamente de 7437 metros cuadrados..

![image](http://i.imgur.com/aDTg1va.png)

una superficie "navegable" de 2210 metros cuadrados

![image](http://i.imgur.com/VPR2Lfb.png)

unos 68 metros de extención oeste este ..

![image](http://i.imgur.com/L7omCsh.png)

y unos 40 de largo norte sur

![image](http://i.imgur.com/TiRJF7C.png)

## Ajuste archivo yaml y mapa
Entonces.. Las cosas que tenemos que trabajar estan en..

    $ cd /tractor_ws/src/ros_lawn_tractor/lawn_tractor_sim/map

y es ahi donde vamos a poner nuestra imagen..

    $ wget http://i.imgur.com/ABXy942.png

ahora tenemos que editar la farm.ylm

    $ sudo nano farm.yalm

![image](http://i.imgur.com/quTkQdY.png)

el código nos debería quedar así..

    #changes by rje1974 7/12/2020

    #image: field.png
    image: ABXy942.png

    #resolution: 0.1
    resolution: .08934

    #origin: [-10.0, -10.0, 0.0]
    origin: [-15.8, -27.7, 0]

    negate: 0
    occupied_thresh: 0.65
    free_thresh: 0.196

![image](http://i.imgur.com/fL76hMm.png)

y así quedo..

![video](https://media.giphy.com/media/5m3Rdv6zlInWTq1NjX/giphy.gif)

Guardamos

    $ docker commit -m "Quedo pero no esta resuelto el tema de los colores" 84b6850fcef8 rosagriculture/tractor_sim:latest

### Observaciones
Lamentablemente no pude resolver que se vea la imagen con colores. No debe de ser muy complicado, pero por ahora no le encontré la vuelta. Tambien viendo los papeles de Al, [este repositorio](https://github.com/gareth-cross/rviz_satellite) entiendo que agrega la capacidad de cargad de mapas satelitales a rviz cosa muy interesante. Esta la posibilidad de hacer una imagen de alta resolución con el drone y no estaría nada mal.
