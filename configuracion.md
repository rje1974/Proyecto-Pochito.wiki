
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

y entonces damos por terminada la configuración.
