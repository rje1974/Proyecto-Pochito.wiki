El paquete del respositorio puede ser utilizado de las siguientes formas: Instalación local, virtualización por medio de docker y de forma virtual en la web.

### Instalación local
Este código https://github.com/linorobot/rosme de LinoRobot (https://linorobot.org/) instalará ROS por usted. Este simulador corre en Ubuntu 16.04 y ROS Kinetic.


```
cd ./home/USER/catkin_ws/src # Ir al directorio del entorno
```
reemplazar el "USER" con tu usuario porque estamos yendo a tu directorio.

```
git clone https://github.com/ros-agriculture/ros_lawn_tractor.git
```

```
git clone https://github.com/bsb808/geonav_transform.git
```

```
cd ..
```

```
rosdep update
```

```
rosdep install -y --from-paths . --ignore-src --rosdistro ${ROS_DISTRO}
```

```
sudo apt-get install python-catkin-tools
```

```
catkin build
```
```
prompt/catkin_ws$ source devel/setup.bash
```

Add new catkin build source to your startup script.

```
echo "source ~/catkin_ws/devel/setup.bash" >> ~/.bashrc
```
```
roslaunch lawn_tractor_sim lawn_tractor_sim.launch
```

### Docker

Si usted tiene no instalado docker, si las instrucciones [estas instrucciones](https://docs.docker.com/install/). Si lo tiene instaldo. Ejecute el siguiente comando:
```
wget https://raw.githubusercontent.com/ros-agriculture/ros_lawn_tractor/master/docker/start.sh
```

```
chmod +x start.sh
```

```
./start.sh
```

```
roslaunch lawn_tractor_sim lawn_tractor_sim.launch
```

## Simulación en la nube
Tutorial sobre utilizacion del simulador de la cortadora de pasto: https://www.loom.com/share/c9868920819a466d827d522a2aa76c8e  
Archivo ROSJect con el simulador ya cargado:  http://www.rosject.io/l/8e95478/

## Como usar el simulador?
El simulador usa ROS Navigation y TEB Planner: https://youtu.be/JuZ8gpx9oO4
