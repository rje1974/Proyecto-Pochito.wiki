## Instalación

Arrancamos con una laptop dell con ubuntu 16.04 y lo común. Hay que enteder que
personalmente soy limitado así que seguramente hay herramientas mejores para resolver
alguno de lo problemas.

Descargamos desde https://github.com/linorobot/rosme este archivos que contienen
un código que permite la instalación automática de todos los paquetenes necesarios
para el correcto funcionamiento de ROS. Yo clone el archivo desde el atom, el cual
me lo instalo en la carpeta que tengo de github dentro de mi directorio personal.

```
$ ./install
```

De ahí vamos a culturizarnos y aprender algo de ROS desde los tutoriales en
http://wiki.ros.org/ROS/Tutorials/ donde nos invitan a configurar el entorno.


## Configuración.

Lo primero que vemos es como ver en un "entorno de situación" mediante:

```
$ printenv | grep ROS
```

que nos da lo siguiente:





Como instalamos en ubuntu 16.04 (kinetic), tenemos que configurar el entorno y para eso ejecutamos:

```
$ source /opt/ros/kinetic/setup.bash
```

Ahora nos falta crear el espacio de trabajo y para esto ejecutamos los siguientes comandos.

```
$ mkdir -p ~/catkin_ws/src
```
```
$ mkdir -p ~/catkin_ws/src
```
```
$ cd ~/catkin_ws/
```
```
$ catkin_make
```
pero esto me arrojo un error, que gracias a stack con un simple:
```
$ pip install catkin_pkg
```
pero ya que estamos le clavamos un:
```
$ pip install --upgrade pip
```
y dejamos todo a cero.

y entonces nuevamente:
```
$ catkin_make
```
y se corrigio el error.. Después hacemos un
```
$ source devel/setup.bash
```
y confirmamos con un
```
$ echo $ROS_PACKAGE_PATH
```
que nos deberia dar algo parecido a esto..
```
$ /home/rje1974/catkin_ws/src:/opt/ros/kinetic/share
```

y entonces damos por terminada la instalacion..
