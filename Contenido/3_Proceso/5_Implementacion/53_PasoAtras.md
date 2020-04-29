Como me re emperne y no lo puede hacer andar decuardo a mis espectativas.. Paso al tema siguiente..


Para correr el simulador:

    docker run -p 6080:80 rosagriculture/tractor_sim



![](http://i.imgur.com/lXeszmX.png)


Connect a joystick to your computer and run simulator and joystick:
docker run -p 6080:80 --device=/dev/input rosagriculture/tractor_sim

Connect a joystick and arduino to your computer and run:
docker run -p 6080:80 --device=/dev/input --device=/dev/ttyUSB0 rosagriculture/tractor_sim

Open browser to:

    http://127.0.0.1:6080/

![](http://i.imgur.com/okfHojh.png)


Abrimos el tractor_sim en RViz

![](http://i.imgur.com/4IiWFXB.png)

![](http://i.imgur.com/mCISiHH.png)

Abrimos el terminator en el docker

![](http://i.imgur.com/9VeD7GJ.png)


    rostopic pub /cmd_vel geometry_msgs/Twist -r 10 -- '[3.0, 0.0, 0.0]' '[0.0, 0.0, 0.0]'

![](http://i.imgur.com/YPPJAX4.png)



![Imgur](https://i.imgur.com/aCP6CvE.gif)


Y en la vida real..

![Imgur](https://i.imgur.com/sPfBTpf.gif)
