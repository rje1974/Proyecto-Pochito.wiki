# GPS

## Chequeo GPS

### GPS Nodo RTK

![GPS Nodo RTK](http://i.imgur.com/50JPZOY.png)

### GPS Tractor

![GPS Tractor](http://i.imgur.com/NFRwa9W.png)

### Las dos pantallas a la vez

#### Tracking

![Tracking](http://i.imgur.com/MfIxzb1.png)

#### Solution

![Solution](http://i.imgur.com/8fps2Jb.png)

#### Baseline

![Baseline](http://i.imgur.com/8p5wbeI.png)

#### Observations

![Observations](http://i.imgur.com/3VyUuLa.png)

#### Settings

![Settings](http://i.imgur.com/Xh1TP1w.png)

#### Update

![Update](http://i.imgur.com/PVPkw0E.png)

#### Logs

![Logs](http://i.imgur.com/PVPkw0E.png)

y estaba todo mal..
El FIX TYPE me da RTK FLOAT y deberia dar RTK FIX
La cuestión es que tenia mal ubicada la antena y el nodo de corrección. Lo corrí y salio andando. Ahora tengo la instalación re precaria pero dando corrección fija..

![Correcta1](http://i.imgur.com/e0JQpYH.png)

![Correcta2](http://i.imgur.com/CfnCkp4.png)

![Correcta1](http://i.imgur.com/d3JF7yh.png)

![Correcta1](http://i.imgur.com/ISEhl5S.png)

Vemos como publica

![Publicacionenservidorweb](http://i.imgur.com/FxBgZru.png)

## Driver nmea_tcp_driver

Instalación

    $ cd ~/catkin_ws/src/

    $ git clone https://github.com/CearLab/nmea_tcp_driver.git

    $ cd ~/catkin_ws

    $ source devel/setup.bash

    $ catkin build

y lo ejecutamos así..

    $ rosrun nmea_tcp_driver nmea_tcp_driver

![Salida](http://i.imgur.com/0VmnkqN.png)

Tira un error pero bueno..

y asi nos quedan los topics..

![topicsnometcp](http://i.imgur.com/6nD3isy.png)

y vemos que publica el fix con

    $ rostopic echo /gpsfix

![gpsfx](http://i.imgur.com/zV3TumW.png)

## gps_heading

Para obtener gps_heading o dirección tenemos que arrancar el joystick y mover el tractor como para obtenerla.. Entonces..

primero chequeamos que tengamos bien el script, principalemnte que este mos suscriptos al topico tcpvel

![](http://i.imgur.com/xIdaX6P.png)

Despues ejecutamos

    $ rosrun pochito gps_heading.py

![](http://i.imgur.com/A4ZfehK.png)

Chequemos los topicos que publica y que publica el topico heading

![](http://i.imgur.com/QsIo5nM.png)

---
header:
  seq: 203
  stamp:
    secs: 1587419232
    nsecs: 14471054
  frame_id: gps
quaternion:
  x: -0.0
  y: 0.0
  z: 0.0941083133185
  w: -0.995561964603


Vemos que no publica nada.. Por esto tenemos que mover con el control al tractor.. para que enganche el heading o la direccion en la que esta mirando...

## roslaunch pochito pochito_nav.launch

1
![1](http://i.imgur.com/m0KSrW1.png)
2
![2](http://i.imgur.com/N26ggc3.png)

### gps_to_pose.launch

![gps_to_pose.launch](http://i.imgur.com/C2Ua8lT.png)

### odom_to_path.py

/root/catkin_ws/src/ros_lawn_tractor/lawn_tractor_navigation/scripts/odom_to_path.py
![odom_to_path.py](http://i.imgur.com/ulvtNvc.png)

## rosrun pochito path_publisher.py

![](http://i.imgur.com/Dzm8IQK.png)

## roslaunch pochito pure_pursuit.launch

![roslaunch pochito pure_pursuit.launch](http://i.imgur.com/OKDdIp4.png)

Lat -35.8855674128
lon -62.7083575979
heigth 109.597

19/04/2020
## Secuencia de inicio nada Rápida y de investigación

abrimos el rqt

    rqt

Nos tira el siguiente error..

```
PluginManager._load_plugin() could not load plugin "GpsRtkPlugin": plugin not available

y despues los siguientes..

    libGL error: pci id for fd 11: 1002:15d8, driver (null)
    libGL error: No driver found
    libGL error: failed to load driver: (null)
    libGL error: pci id for fd 11: 1002:15d8, driver (null)
    pci id for fd 14: 1002:15d8, driver (null)
    libGL error: failed to create dri screen
    libGL error: failed to load driver: radeonsi
```


Chequemos que topicos tenemos funcionando.


root@juan:~/tractor_ws# rostopic list
/cmd_vel
/diagnostics
/joy
/move_base/cancel
/move_base/cmd_vel
/raw_vel
/rosout
/rosout_agg
/teleop/cmd_vel


### Tomamos control con el joystick..

    roslaunch pochito joystick.launch

el rostopic list tira esto

/cmd_vel
/diagnostics
/joy
/joy/set_feedback
/move_base/cancel
/move_base/cmd_vel
/raw_vel
/rosout
/rosout_agg
/teleop/cmd_vel


Misteriosamente igual que el anterior...


### Inciamo el GPS

    rosrun nmea_tcp_driver nmea_tcp_driver

Linea de trabajo..

### Envio de comandos

Basado en:

https://www.google.com/search?client=ubuntu&channel=fs&q=sen+command+to+ros&ie=utf-8&oe=utf-8
http://wiki.ros.org/robotican/Tutorials/Command%20you%20robot%20with%20simple%20motion%20commands

Controlamos el joystick

roslaunch pochito joystick.launch

Para adelante y a la derecha
rostopic pub /cmd_vel geometry_msgs/Twist -r 10 -- '[0.3, 0.0, 0.0]' '[0.0, 0.0, -0.9]'


Para adelante
rostopic pub /cmd_vel geometry_msgs/Twist -r 10 -- '[3.0, 0.0, 0.0]' '[0.0, 0.0, 0.0]'

Re direccionado del tcp al gps.. parece que anda
rosrun topic_tools relay /tcpfix /gps
