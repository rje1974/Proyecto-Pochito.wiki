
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
