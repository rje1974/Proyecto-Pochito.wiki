## ROS Tractor.

### Instalación Imagen ubiquityrobotics.
En las generales cuando hablamos de ROS tractor, lo estamos haciendo de la imagen de la RPI que cedió Ubiquity Robot a la comunidad ROS.
Las imagenes estan en [este enlace](https://downloads.ubiquityrobotics.com/pi.html). Particularmente tuve problemas con la ultima **2019-06-19-ubiquity-xenial-lxde-raspberry-pi.img.xz** , que cuando estabamos trabajando era la ultima. No puede hacer andar el nodo wifi que monta, asi que use la anterior a esa que es **2019-02-19-ubiquity-xenial-lxde-raspberry-pi.img.xz** . Esta también tienen algunos problemas de autorizaciones en las llaves de certificación; pero nada muy complicado y lo fui resolviendo. Comencemos:

```
wget https://ubiquity-pi-image.sfo2.cdn.digitaloceanspaces.com/2019-02-19-ubiquity-xenial-lxde-raspberry-pi.img.xz
```

La quemamos en una MicroSD con el Balena Etcher y la ponemos en la RPI. La carga inicial es lenta porque tiene que acomodar la imagen al tamaño de la tarjeta. Yo use una de 8 Gb "Clase 10" que tenia a las vueltas.

### Conectividad Imagen ubiquityrobotics.
Una vez terminado la carga nos va a mostrar una SSID con el nombre **ubiquityrobotXXXX** y las "XXXX" son la MAC de nuestra RPI. Yo para hacer mas rapido la conecte con un cable lan a mi red y la busque con el AngryIpScanner, que siempre es útil para buscar cosas perdidas en una red. Como ya viene con un servidor SSH instalado y configurado, nos conectamos directo.

```
ssh ubuntu@192.168.196.140 # la clave inicial es "ubuntu"
```

### Accesibilidad.
Lo primero que hice fue instalar el Zerotier.

```
curl -s https://install.zerotier.com | sudo bash
```

Agregamos nuestra base a la red.
```
sudo zerotier-cli join 3efa5cb78aba755f
```

### Puesta a punto.
Inmediatamente intente hacer una actualización del sistema pero me encontré con un problema en las autorizaciones y con el UTF8. Para lo cual con los siguientes comandos lo solucionan.
```
sudo apt-key del 421C365BD9FF1F717815A3895523BAEEB01FA116
```

```
sudo -E apt-key adv --keyserver 'hkp://keyserver.ubuntu.com:80' --recv-key C1CF6E31E6BADE8868B172B4F42ED6FBAB17C654
```

```
sudo apt clean && sudo apt update
```

```
sudo aptitude upgrade
```

```
dpkg-reconfigure locales
```
y agregue "es_AR.UTF-8" que me estaba faltando y me tiraba error.

### Configuración ROS Tractor.
El entorno ROS que brida la imagen necesita de personalización para ser funcional. Para eso lo primero que hacemos es detener lo que se esta ejecutando y podemos romper.

```
sudo systemctl stop roscore.service # Paramos roscore
```
#### Change startup launch file service.
Estos son los archivos de servicio sytemd que son relevantes:
+ /etc/systemd/system/roscore.service
+ /etc/systemd/system/magni-base.service


Como se puede imaginar roscore.service inicia roscore, magni-base.service inicia los nodos centrales para Magni, [nuestra proderosa base mobil](https://ubiquityrobotics.com/).
Si usted mira el código en magni-base.service, verá que incia el  script en /usr/sbin/magni-base . La parte mas relevante del código se encuentra en la linea 32:
```
roslaunch magni_demos teleop.launch &
```
Esto ejecuta el archivo **teleop.launch** para el paquete **magni_demos**. Si Usted ya ejecuto el archivo desde algún nodo, usted deberá:
+ Hacer copias **/etc/systemd/system/magni-base.service** y **/usr/sbin/magni-base** en sus respectivos directorios, nombrandolos de una forma relevante para su robot (CITAR EJEMPLO).
+ Cambiar su version del script en **/usr/sbin/** para ejecutar el archivo que desea y su versión del archivo de servicio en **/etc/systemd/system/** para que apunte a su script.

Despues ejecute:
```
sudo systemctl disable magni-base
```
y
```
sudo systemctl enable {YOUR SERVICE}
```

Nota: Podes configurar nuestro propio servicio en cambio, mediante la edicion de **/usr/sbin/magni-base** apuntado a nuestro propio archivo de incio.

#### WIFI Setup
##### hosts

```
.bashrc
```

Env variable for hostname:
Environment variables are shell-local on linux, not global. So when you are setting the ROS_MASTER_URI environment variable you are not changing for the service that runs it on boot.
Please edit /etc/ubiquity/env.sh, which is where the bootup launch process gets its environment configuration. This is also sourced into your shell by default on the Raspberry Pi.

```
ubuntu@gps:~$ more /etc/ubiquity/env.sh
```
```
#!/bin/sh
export ROS_HOSTNAME=$(hostname).local
export ROS_MASTER_URI=http://$ROS_HOSTNAME:11311
```

Change name of robot:

```
sudo nano /etc/ubiquity/env.sh
```
```
#!/bin/sh
export ROS_HOSTNAME=$(hostname).local
export ROS_MASTER_URI=http://$ROS_HOSTNAME:11311
```

To match your **.bashrc** settings:
Example:
```
#!/bin/sh
export ROS_HOSTNAME=tractor
export ROS_MASTER_URI=http://tractor:11311
```


I don't know how if it is possible in a clean way. A quick and dirty hack for Linux would be the misuse of the launch-prefix attribute.
In your package foo, create a file named kickstart with the content
```
#!/bin/bash
rosservice call --wait /global_localization &
exec "$@"
```

Then, make it executable using
```
chmod +x kickstart
```

Finally, add the following attribute to one of your <node> declarations in the launch file:
```
launch-prefix="$(find foo)/kickstart"
```

This will coax roslaunch into executing the kickstart script with the real node launch command line as parameters. The script performs the service call and executes the remainder of the command line, thus launching the node.
The --wait parameter ensures that the service is actually available, and the ampersand at the end of the rosservice line runs the call in the background, so the node launch will not be delayed.


### Tiempo
En todo el tiempo es un problema mayor. En dos maquinas que deberían controlarse y mantener cierta cronicidad, esto aumenta lo problemas. Influye en la solución también que hay escenarios de implementación en los cuales la conexión a la INTERNE no va a estar siempre presente y por lo tanto una solución solida involucra que o instalemos un servidor ntp dentro de la red que va a correr nuestro sistema o que resolvamos con un rtc o que usemos chrony.. Yo use esta ultima opción.. Lamentablemente no documente bien cuando lo hice y queda pendiente para cuando revise toda la documentación resolver esto de una forma prolija.. Aquí hay algo de la info..

https://pimylifeup.com/using-ntp-on-linux-with-chrony/

https://www.raspberrypi.org/forums/viewtopic.php?t=69582

https://www.linuxtechi.com/sync-time-in-linux-server-using-chrony/

https://opensource.com/article/18/12/manage-ntp-chrony
