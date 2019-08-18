### Instalando ROS Tractor.
En las generales cuando hablamos de ROS tractor, lo estamos haciendo de la imagen de la RPI que cedió Ubiquity Robot a la comunidad ROS.
Las imagenes estan en este enlace https://downloads.ubiquityrobotics.com/pi.html . Particularmente tuve problemas con la ultima 2019-06-19-ubiquity-xenial-lxde-raspberry-pi.img.xz ,  que cuando estabamos trabajando era la ultima. No puede hacer andar el nodo wifi que monta, asi que use la anterior a esa que es 2019-02-19-ubiquity-xenial-lxde-raspberry-pi.img.xz . Esta tambien tenien algunos problemas de autorizaciones en las llaves pero lo fui resolviendo, como lo veran mas adelante. Comencemos:

```
wget https://ubiquity-pi-image.sfo2.cdn.digitaloceanspaces.com/2019-02-19-ubiquity-xenial-lxde-raspberry-pi.img.xz
```

La quemamos en una MicroSD con el Balena Etcher y la ponemos en la RPI. La carga inicial es lenta porque tiene que acomodar la imagen al tamaño de la tarjeta. Yo use una de 8 Gb "Clase 10" que tenia a las vueltas. Una vez terminado la carga nos va a mostrar una SSID con el nombre ubiquityrobotXXXX y las "XXXX" son la MAC de nuestra RPI. Yo para hacer mas rapido la conecte con un cable lan a mi red y la busque con el AngryIpScanner, que siempre es util para buscar cosas perdidas en una red. Como ya viene con un servidor SSH instalado y configurado, nos conectamos directo.

```
ssh ubuntu@192.168.196.140 # la clave inicial es "ubuntu"
```

Lo primero que hice fue instalar el zerotier.

```
curl -s https://install.zerotier.com | sudo bash
```

Agregamos nuestra base a la red.
```
sudo zerotier-cli join 3efa5cb78aba755f
```
Inmediantamente intenete hacer una actualizacion del sistema pero me encontre con un problema en las autorizaciones y con el UTF8. Para lo cual con los siguientes comandos lo solucionan.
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

### Configuración de la Imagen.
Lo pongo crudo para que falte. Esta originado en el sporte de la [página de ubiquityrobotics](https://forum.ubiquityrobotics.com/)

How the image is built:

Stop roscore:
sudo systemctl stop roscore.service

Change startup launch file service
Here are the systemd service files that are relevant.
/etc/systemd/system/roscore.service
and /etc/systemd/system/magni-base.service
As you can imagine roscore.service launches roscore
magni-base.service starts the core nodes for Magni, our powerful mobile base (https://ubiquityrobotics.com/).
If you look in magni-base.service, you see that it launches the script at /usr/sbin/magni-base
The relevant part of this script is line 32 roslaunch magni_demos teleop.launch & this launches the launch file teleop.launch from the magni_demos package.
If you already have a launch file for the nodes you should make a copy of both /etc/systemd/system/magni-base.service /usr/sbin/magni-base in their respective directories, naming them to whatever is relevant to your robot.
Change your version of the script in /usr/sbin/ to launch the file you want, and your version of the service file in /etc/systemd/system/ to point to your script.
Then run sudo systemctl disable magni-base and sudo systemctl enable {YOUR SERVICE}

NOTE:  We can setup our own service instead.
Edit /usr/sbin/magni-base to point to your own launch file

WIFI Setup
hosts
.bashrc



Env variable for hostname:
Environment variables are shell-local on linux, not global. So when you are setting the ROS_MASTER_URI environment variable you are not changing for the service that runs it on boot.
Please edit /etc/ubiquity/env.sh, which is where the bootup launch process gets its environment configuration. This is also sourced into your shell by default on the Raspberry Pi.
ubuntu@gps:~$ more /etc/ubiquity/env.sh
#!/bin/sh
export ROS_HOSTNAME=$(hostname).local
export ROS_MASTER_URI=http://$ROS_HOSTNAME:11311
Change name of robot:
sudo nano /etc/ubiquity/env.sh

#!/bin/sh
export ROS_HOSTNAME=$(hostname).local
export ROS_MASTER_URI=http://$ROS_HOSTNAME:11311

To match your .bashrc settings:
Example:
#!/bin/sh
export ROS_HOSTNAME=tractor
export ROS_MASTER_URI=http://tractor:11311



<node pkg="rosservice" type="rosservice" name="tractor_startup" args="call --wait /relay_cmd 3 1"/>

I don't know how if it is possible in a clean way. A quick and dirty hack for Linux would be the misuse of the launch-prefix attribute.
In your package foo, create a file named kickstart with the content
#!/bin/bash
rosservice call --wait /global_localization &
exec "$@"
Then, make it executable using
chmod +x kickstart
Finally, add the following attribute to one of your <node> declarations in the launch file:
launch-prefix="$(find foo)/kickstart"
This will coax roslaunch into executing the kickstart script with the real node launch command line as parameters. The script performs the service call and executes the remainder of the command line, thus launching the node.
The --wait parameter ensures that the service is actually available, and the ampersand at the end of the rosservice line runs the call in the background, so the node launch will not be delayed.
