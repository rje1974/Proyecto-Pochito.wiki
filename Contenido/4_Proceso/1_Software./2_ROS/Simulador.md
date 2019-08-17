## Como usar el simulador?
El simulador usa ROS Navigation y TEB Planner: https://youtu.be/JuZ8gpx9oO4

## Simulación en la nueve
Tutorial sobre utilizacion del simulador de la cortadora de pasto: https://www.loom.com/share/c9868920819a466d827d522a2aa76c8e  
Archivo ROSJect con el simulador ya cargado:  http://www.rosject.io/l/8e95478/

## Instalación local
Si Usted no tiene Ubuntu 16.04 instalado en su comutadora corriendo ROS Kinetic.  Este código https://github.com/linorobot/rosme de LinoRobot (https://linorobot.org/) instalará ROS por usted.

Este simulador corre en Ubuntu 16.04 y ROS Kinetic.


```
cd ./home/USER/catkin_ws/src # Ir al directorio del entorno.
```
reemplazar el "USER" con tu usuario porque estamos yendo a tu directorio.
```
USER/catkin_ws/src$ git clone https://github.com/ros-agriculture/ros_lawn_tractor.git
```
```
USER/catkin_ws/src$ git clone https://github.com/bsb808/geonav_transform.git
```
```
USER/catkin_ws/src$ cd ..
```
```
USER/catkin_ws$ rosdep update
```
```
USER/catkin_ws$ rosdep install -y --from-paths . --ignore-src --rosdistro ${ROS_DISTRO}
```
```
USER/catkin_ws$ sudo apt-get install python-catkin-tools
```
```
USER/catkin_ws$ catkin build
```
```
prompt/catkin_ws$ source devel/setup.bash
```

Add new catkin build source to your startup script.
```
USER/catkin_ws$ echo "source ~/catkin_ws/devel/setup.bash" >> ~/.bashrc
```
```
USER/catkin_ws$ roslaunch lawn_tractor_sim lawn_tractor_sim.launch
```

## Docker
If you have docker installed skip to Download Start File.

**Install Docker**
Docker install instructions - https://docs.docker.com/install/

**Download Start File**
```
prompt$ wget https://raw.githubusercontent.com/ros-agriculture/ros_lawn_tractor/master/docker/start.sh
```
```
prompt$ chmod +x start.sh
```
```
prompt$ ./start.sh
```
```
..... wait for image to download ......
```
```
docker/prompt$ roslaunch lawn_tractor_sim lawn_tractor_sim.launch
```
