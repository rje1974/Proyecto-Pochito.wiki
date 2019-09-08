## .bashrc
El **.bashrc** es el archivo de configuracion de la consola o [bash](https://manpages.ubuntu.com/manpages/xenial/en/man1/bash.1.html). Necesitamos que tenga una configuracion particular en cada una de las partes (juan y tractor)para poder correr ROS de forma correcta. Para esto debemos agregar unas lineas de código en cada uno de los **.bashrc**.

### juan

En el del juan por medio del nano...

    sudo nano /home/USER/.bashrc

agregamos el siguiente codigo al final del archivo.

    # Configuracion ROS

    # Directorios de trabajo
    source /opt/ros/kinetic/setup.bash
    source ~/catkin_ws/devel/setup.bash

    # Mi nombre dentro de ROS
    export ROS_HOSTNAME=juan

    # Direccion del maestro
    export ROS_MASTER_URI=http://tractor:11311/
    #export ROS_IP=0.0.0.0 # Listen on any interface

### tractor

En el del tractor por medio del nano...

    sudo nano /home/ubuntu/.bashrc

agregamos el siguiente codigo al final del archivo.

    # Configuracion ROS

    # Directorios de trabajo
    source /opt/ros/kinetic/setup.bash
    source /home/ubuntu/catkin_ws/devel/setup.bash
    source /etc/ubiquity/env.sh
    export ROS_PARALLEL_JOBS=-j2 # Limit the number of compile threads due to memory$

    # Mi nombre dentro de ROS
    export ROS_HOSTNAME=tractor


    #export ROS_IP=0.0.0.0 # Listen on any interface
