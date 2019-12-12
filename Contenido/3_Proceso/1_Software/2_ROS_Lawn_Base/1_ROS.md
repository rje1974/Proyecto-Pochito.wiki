Y aparecio Docker y cambio todo.. Lo de abajo es viejo porque ahora como todo es "DOCKER" ya armamos una imagen.





### Instalando ROS.
Comenzamos descargando [rosme](https://github.com/linorobot/rosme) que es un script que permite la instalación de forma automática de todos los paquetenes necesarios
para el correcto funcionamiento de ROS.

![Página de descarga de rosme](https://raw.githubusercontent.com/rje1974/ros_lawn_tractor/master/site/photo/Selecci%C3%B3n_008.png)

Yo particularmente clone el archivo desde el atom, el cual
me lo instalo en la carpeta que tengo de github dentro de mi directorio personal. Posteriormente deberemos abrir la consola y en el directorio donde queremos que quede instalado ejecutar:

```
$ ./install
```

![Ejecución Instalación 1](https://raw.githubusercontent.com/rje1974/ros_lawn_tractor/master/site/photo/Selecci%C3%B3n_011.png)

![Ejecución Instalación 2](https://raw.githubusercontent.com/rje1974/ros_lawn_tractor/master/site/photo/Selecci%C3%B3n_012.png)

Y eso es todo lo que corresponde a la instalación propiamente dicha. De ahí vamos a culturizarnos y aprender algo de ROS desde los tutoriales en
http://wiki.ros.org/ROS/Tutorials/ donde estan los siguientes pasos para configurar el entorno  entonces damos por terminada la instalación..

### Instalando ROS Lawn Tractor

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

y entonces damos por terminada la configuración.
